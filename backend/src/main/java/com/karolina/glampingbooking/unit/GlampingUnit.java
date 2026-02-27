package com.karolina.glampingbooking.unit;

import jakarta.persistence.*;
import lombok.*;

import java.math.BigDecimal;
import java.time.OffsetDateTime;
import java.time.ZoneOffset;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
@Entity
@Table(name = "glamping_units")
public class GlampingUnit {
  @Id
  @GeneratedValue(strategy = GenerationType.IDENTITY)
  private Long id;

  @Column(name = "name", nullable = false, length = 150)
  private String name;

  @Enumerated(EnumType.STRING)
  @Column(name = "type", nullable = false, length = 30)
  private GlampingType type;

  @Column(name = "location", nullable = false, length = 150)
  private String location;

  @Column(name = "capacity", nullable = false)
  private int capacity;

  @Builder.Default
  @Column(name = "active", nullable = false)
  private boolean active = true;

  @Column(name = "nightly_price", nullable = false, precision = 10, scale = 2)
  private BigDecimal nightlyPrice;

  @Column(name = "created_at", nullable = false, updatable = false)
  private OffsetDateTime createdAt;

  @PrePersist
  void onCreate() {
    if (this.createdAt == null) this.createdAt = OffsetDateTime.now(ZoneOffset.UTC);
  }
}
