Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE34606A33F
	for <linux-mediatek@archiver.kernel.org>; Thu,  3 Dec 2026 02:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hR9ntyCr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZEcQ/zRj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JadrPx9D3NQd9gxr+j4csFV5Ss2RPt+Eu9eFats0RuQ=; b=hR9ntyCrujuBQMogaMjr+ncj6s
	4qF44HIuGQcXVwXHcDK4B0CsP0TtThNyHk3xcwhZ//jvKkmPbzqZOvMgY16c7qJiLR9JBg/G0PT3k
	8fJI60EXdcSfCCcejxpewBTjEnAerzWITWD3GTtd2B28L4ydzfG9rY9HPwygg9u36el3Yxnz2ZLrW
	f3BeBxuIenH8uz/lBEV3nVjnLOQKrpiyGKkNvfXHEtqy2zkaSr3C40vkmhtIWRwH5chVaNXwIeqev
	kJVOE0cS5+LjZO8EdY+oH+kr4tBVY1QoOVEbWSEmghmjD+DBRfYRn5WKHP248k70y2B21SC/9SeLH
	xzOE3a6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwQb-0000000DDIF-26SZ;
	Thu, 03 Dec 2026 02:20:09 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwQS-0000000DD6m-1oOI;
	Thu, 03 Dec 2026 02:20:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C8DC940DA9;
	Thu,  3 Dec 2026 02:19:59 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796264399;
	b=MNiBIcrfIHniS/O6gcP97GHbo9epAiKFAtmCMYjqrjDnYasBxRDKa5YcUoXNNSFEQZ2R
	 cnt7ozRxPaRKINa40QJ2/G1Z1rZ9N6EJoJ0DQsO6AE202hcviD7rNchmkw3kiQweuR9/P
	 GgksG+mlc44NpE216W0xsE5+3vLxR+X12RHHHyyv4m2zteg/vPTCjrq9kwUtdjNZaLc6J
	 ouItG/VQ35uDrel3uykyZAqEdsj5yqRrGtnyCven8D6hQbKlrp5ed4UtMEBdo7gNinNwz
	 6SfBHFcUzoIr204GgX6nUnQ3Tpsk1QKDK1YCitmr6/wQUfkSs8ZcbUe+2ucSl9h6fpg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796264399;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JadrPx9D3NQd9gxr+j4csFV5Ss2RPt+Eu9eFats0RuQ=;
	b=z+u9jIcn/Y7j/ayNqkWv1nUdFE308klipaf0OvVWkFEytTFbO6sUCBR9xLg/MFWUpZXZ
	 /Bs5afI2fAT+svypYlrJumkQUyKWUuU7MlLoZ1C0Mbl7VPLXbWBAv8FtqSvsiPwU0haO3
	 OKxSFzVZuIZIbOBxCA/U7w49AMZHeW65Oo4EEA4LAIlkMOBm3XCHANq5A0qONHZVKSguD
	 mf5xpO+H/m9tM12oRQ4zoh0jxHz0hpqgcltgS430M0/yIUFr0WWkdq5BPlBJjJno4HTbX
	 E0DXeSMZnI8SPGmvrf+l/czBO8vUD2aPchJUre8aNX2LiTrk4o86xv50vaamqYlBfig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 975CE1F0089A;
	Thu,  3 Dec 2026 02:19:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796264399;
	bh=JadrPx9D3NQd9gxr+j4csFV5Ss2RPt+Eu9eFats0RuQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=ZEcQ/zRj/dUJzhgf+CQyhbFKmzpACZITaalA7UKMlWFoeVbvZIaaVK3figsML8L3W
	 +rIdvWaEMsGntFA/t60wlrWEyF/CRFXc1i1PAIqq2Jdj/McC1iSg8PFCuLf9lx+JBO
	 NA0qvgtuQ2XQkbsEkZwy2Lc2K0TpTxgr1QxOd6cyI3XxBmRj7cGTUPG6VRyV8JP39+
	 PgbGleBlYDv4Kufh40cDGrY4I2C8lyY6MGXTANtVfLrfsOBlBo9Wtu9BrA5fRwgiIN
	 Aj7qRAMsPCEFcKqXs7KpbcMYb8hg/gNOYx+JTQwf1QX66iBsPxqfJU5awXy82OzN3i
	 co97uOmWyTQCw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 220B64F758;
	Thu,  3 Dec 2026 02:19:58 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: daniel.lezcano@kernel.org, rafael@kernel.org, rui.zhang@intel.com, 
 lukasz.luba@arm.com
Cc: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
 bchihi@baylibre.com, nfraprado@collabora.com, linux-pm@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 phone-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 4/5] thermal/drivers/mediatek/lvts: recompute shared
 trips and mask first
Date: Thu, 03 Dec 2026 02:20:00 +0000
Message-Id: <20261203021956.43607-5-iasnezhkov@gmail.com>
In-Reply-To: <20261203021956.43607-1-iasnezhkov@gmail.com>
References: <20261203021956.43607-1-iasnezhkov@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796264396; l=9859;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=ZVV8BMqCjHwEGpgyLYH9D8dR+tHHGBF7C4T6iE+vgOE=;
 b=7W2+M9BP+S+cbQyyzCxEwd1BQUTFAa4AKcL48NpnSJIwExZfS3/UQRe0RqzejfQufmKiZJFBP
 zN/atiGSvvuCLHp3vD2cjEtR0y7UiEnvOxPXwDD402aX8EFRYG0TZ0I
X-Developer-Key: i=iasnezhkov@gmail.com; a=ed25519;
 pk=hQgXfiWi4ukk2jh4BHu1vRVhg9BUivo//AFp50AKMag=
X-Endpoint-Received: by B4 Relay for iasnezhkov@gmail.com/mindone2026 with
 auth_id=1643
X-Original-From: Ilia Snezhkov <iasnezhkov@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: iasnezhkov@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ilia Snezhkov <iasnezhkov@gmail.com>

Multi-sensor threshold management in lvts_set_trips() has four issues:

1. lvts_should_update_thresh() compares `high > lvts_ctrl->high_thresh`
   without excluding INT_MAX (no upper trip). When any sensor on a
   controller has no active upper trip, INT_MAX wins the comparison,
   overwrites lvts_ctrl->high_thresh with INT_MAX, passes INT_MAX to
   lvts_temp_to_raw(), and leaves sibling sensors with finite trips
   masked while high_offset_inten stays enabled for the INT_MAX sensor.

2. When the sensor currently holding lvts_ctrl->high_thresh cools down
   to a lower high threshold, lvts_should_update_thresh() sees no
   sensor matching the old threshold and installs the cooling sensor's
   threshold instead of scanning siblings for the next highest finite
   threshold, leaving hotter siblings masked.

3. lvts_update_irq_mask() requires both low_thresh and high_thresh to
   match simultaneously, masking the high-offset interrupt of sibling
   sensors that share the same high_thresh with a different low_thresh.

4. lvts_set_trips() enables bits in LVTS_MONINT via
   lvts_update_irq_mask() before writing LVTS_OFFSETL and LVTS_OFFSETH,
   exposing a window where interrupts are enabled against stale
   threshold registers.

Replace lvts_should_update_thresh() with lvts_recompute_thresh(), which
selects the highest finite high threshold across valid sensors (breaking
ties by highest low threshold so upward trips remain armed on cooler
siblings, and falling back to the highest finite low threshold only when
no sensor has a finite upper trip). Match low and high interrupt masks
independently, skip converting new_high == INT_MAX (leaving
LVTS_OFFSETH untouched with high_offset_inten masked), and mask all
offset interrupts before updating LVTS_OFFSETL and LVTS_OFFSETH.

Fixes: 2bba1acf7a4c ("thermal/drivers/mediatek/lvts_thermal: Manage threshold between sensors")
Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
---
Changes in v2:
- New consolidated patch combining v1 patch 2/4's INT_MAX trip handling
  with lvts_recompute_thresh(), independent low/high IRQ mask matching,
  and masking offset IRQs before writing LVTS_OFFSETL/LVTS_OFFSETH.

Found and drafted with an AI coding assistant.

 drivers/thermal/mediatek/lvts_thermal.c | 200 +++++++++++++++---------
 1 file changed, 128 insertions(+), 72 deletions(-)

diff --git a/drivers/thermal/mediatek/lvts_thermal.c b/drivers/thermal/mediatek/lvts_thermal.c
index aaadc00..7b4ede8 100644
--- a/drivers/thermal/mediatek/lvts_thermal.c
+++ b/drivers/thermal/mediatek/lvts_thermal.c
@@ -385,61 +385,108 @@ static int lvts_get_temp(struct thermal_zone_device *tz, int *temp)
 	return 0;
 }
 
+static const u32 lvts_high_offset_inten_masks[] = {
+	LVTS_MONINT_OFFSET_HIGH_INTEN_SENSOR0,
+	LVTS_MONINT_OFFSET_HIGH_INTEN_SENSOR1,
+	LVTS_MONINT_OFFSET_HIGH_INTEN_SENSOR2,
+	LVTS_MONINT_OFFSET_HIGH_INTEN_SENSOR3,
+};
+
+static const u32 lvts_low_offset_inten_masks[] = {
+	LVTS_MONINT_OFFSET_LOW_INTEN_SENSOR0,
+	LVTS_MONINT_OFFSET_LOW_INTEN_SENSOR1,
+	LVTS_MONINT_OFFSET_LOW_INTEN_SENSOR2,
+	LVTS_MONINT_OFFSET_LOW_INTEN_SENSOR3,
+};
+
+static void lvts_mask_offset_irqs(struct lvts_ctrl *lvts_ctrl)
+{
+	u32 value;
+	int i;
+
+	value = readl(LVTS_MONINT(lvts_ctrl->base));
+	lvts_for_each_valid_sensor(i, lvts_ctrl)
+		value &= ~(lvts_low_offset_inten_masks[i] |
+			   lvts_high_offset_inten_masks[i]);
+	writel(value, LVTS_MONINT(lvts_ctrl->base));
+}
+
 static void lvts_update_irq_mask(struct lvts_ctrl *lvts_ctrl)
 {
-	static const u32 high_offset_inten_masks[] = {
-		LVTS_MONINT_OFFSET_HIGH_INTEN_SENSOR0,
-		LVTS_MONINT_OFFSET_HIGH_INTEN_SENSOR1,
-		LVTS_MONINT_OFFSET_HIGH_INTEN_SENSOR2,
-		LVTS_MONINT_OFFSET_HIGH_INTEN_SENSOR3,
-	};
-	static const u32 low_offset_inten_masks[] = {
-		LVTS_MONINT_OFFSET_LOW_INTEN_SENSOR0,
-		LVTS_MONINT_OFFSET_LOW_INTEN_SENSOR1,
-		LVTS_MONINT_OFFSET_LOW_INTEN_SENSOR2,
-		LVTS_MONINT_OFFSET_LOW_INTEN_SENSOR3,
-	};
-	u32 value = 0;
+	bool low_valid = lvts_ctrl->low_thresh != -INT_MAX &&
+			 lvts_ctrl->low_thresh != INT_MIN;
+	bool high_valid = lvts_ctrl->high_thresh != INT_MAX &&
+			  lvts_ctrl->high_thresh != INT_MIN;
+	u32 value;
 	int i;
 
 	value = readl(LVTS_MONINT(lvts_ctrl->base));
 
 	lvts_for_each_valid_sensor(i, lvts_ctrl) {
-		if (lvts_ctrl->sensors[i].high_thresh == lvts_ctrl->high_thresh
-		    && lvts_ctrl->sensors[i].low_thresh == lvts_ctrl->low_thresh) {
-			/*
-			 * The minimum threshold needs to be configured in the
-			 * OFFSETL register to get working interrupts, but we
-			 * don't actually want to generate interrupts when
-			 * crossing it.
-			 */
-			if (lvts_ctrl->low_thresh == -INT_MAX) {
-				value &= ~low_offset_inten_masks[i];
-				value |= high_offset_inten_masks[i];
-			} else {
-				value |= low_offset_inten_masks[i] | high_offset_inten_masks[i];
-			}
-		} else {
-			value &= ~(low_offset_inten_masks[i] | high_offset_inten_masks[i]);
-		}
+		/*
+		 * The minimum threshold needs to be configured in the
+		 * OFFSETL register to get working interrupts, but we
+		 * don't actually want to generate interrupts when
+		 * crossing it.
+		 */
+		if (low_valid &&
+		    lvts_ctrl->sensors[i].low_thresh == lvts_ctrl->low_thresh)
+			value |= lvts_low_offset_inten_masks[i];
+		else
+			value &= ~lvts_low_offset_inten_masks[i];
+
+		if (high_valid &&
+		    lvts_ctrl->sensors[i].high_thresh == lvts_ctrl->high_thresh)
+			value |= lvts_high_offset_inten_masks[i];
+		else
+			value &= ~lvts_high_offset_inten_masks[i];
 	}
 
 	writel(value, LVTS_MONINT(lvts_ctrl->base));
 }
 
-static bool lvts_should_update_thresh(struct lvts_ctrl *lvts_ctrl, int high)
+static void lvts_recompute_thresh(struct lvts_ctrl *lvts_ctrl,
+				  int *low, int *high)
 {
+	bool has_high = false;
+	bool has_low = false;
+	int best_high = INT_MIN;
+	int best_high_low = -INT_MAX;
+	int best_low = -INT_MAX;
 	int i;
 
-	if (high > lvts_ctrl->high_thresh)
-		return true;
+	lvts_for_each_valid_sensor(i, lvts_ctrl) {
+		int s_low = lvts_ctrl->sensors[i].low_thresh;
+		int s_high = lvts_ctrl->sensors[i].high_thresh;
 
-	lvts_for_each_valid_sensor(i, lvts_ctrl)
-		if (lvts_ctrl->sensors[i].high_thresh == lvts_ctrl->high_thresh
-		    && lvts_ctrl->sensors[i].low_thresh == lvts_ctrl->low_thresh)
-			return false;
+		if (s_high == INT_MIN && s_low == INT_MIN)
+			continue;
+
+		if (s_high != INT_MAX && s_high != INT_MIN) {
+			if (!has_high || s_high > best_high ||
+			    (s_high == best_high && s_low > best_high_low)) {
+				has_high = true;
+				best_high = s_high;
+				best_high_low = s_low;
+			}
+		} else if (s_low != -INT_MAX && s_low != INT_MIN) {
+			if (!has_low || s_low > best_low) {
+				has_low = true;
+				best_low = s_low;
+			}
+		}
+	}
 
-	return true;
+	if (has_high) {
+		*low = best_high_low;
+		*high = best_high;
+	} else if (has_low) {
+		*low = best_low;
+		*high = INT_MAX;
+	} else {
+		*low = -INT_MAX;
+		*high = INT_MAX;
+	}
 }
 
 static int lvts_set_trips(struct thermal_zone_device *tz, int low, int high)
@@ -449,51 +496,60 @@ static int lvts_set_trips(struct thermal_zone_device *tz, int low, int high)
 						   sensors[lvts_sensor->id]);
 	const struct lvts_data *lvts_data = lvts_ctrl->lvts_data;
 	void __iomem *base = lvts_sensor->base;
-	u32 raw_low = lvts_temp_to_raw(low != -INT_MAX ? low : LVTS_MINIMUM_THRESHOLD,
-				       lvts_data);
-	u32 raw_high = lvts_temp_to_raw(high, lvts_data);
 	bool should_update_thresh;
+	int new_low, new_high;
 
 	guard(spinlock)(&lvts_ctrl->lock);
 
 	lvts_sensor->low_thresh = low;
 	lvts_sensor->high_thresh = high;
 
-	should_update_thresh = lvts_should_update_thresh(lvts_ctrl, high);
+	lvts_recompute_thresh(lvts_ctrl, &new_low, &new_high);
+	should_update_thresh = new_low != lvts_ctrl->low_thresh ||
+			       new_high != lvts_ctrl->high_thresh;
+
 	if (should_update_thresh) {
-		lvts_ctrl->high_thresh = high;
-		lvts_ctrl->low_thresh = low;
-	}
-	lvts_update_irq_mask(lvts_ctrl);
+		u32 raw_low = lvts_temp_to_raw(new_low != -INT_MAX ? new_low :
+					       LVTS_MINIMUM_THRESHOLD,
+					       lvts_data);
 
-	if (!should_update_thresh)
-		return 0;
+		lvts_mask_offset_irqs(lvts_ctrl);
 
-	/*
-	 * Low offset temperature threshold
-	 *
-	 * LVTS_OFFSETL
-	 *
-	 * Bits:
-	 *
-	 * 14-0 : Raw temperature for threshold
-	 */
-	pr_debug("%s: Setting low limit temperature interrupt: %d\n",
-		 thermal_zone_device_type(tz), low);
-	writel(raw_low, LVTS_OFFSETL(base));
+		lvts_ctrl->low_thresh = new_low;
+		lvts_ctrl->high_thresh = new_high;
 
-	/*
-	 * High offset temperature threshold
-	 *
-	 * LVTS_OFFSETH
-	 *
-	 * Bits:
-	 *
-	 * 14-0 : Raw temperature for threshold
-	 */
-	pr_debug("%s: Setting high limit temperature interrupt: %d\n",
-		 thermal_zone_device_type(tz), high);
-	writel(raw_high, LVTS_OFFSETH(base));
+		/*
+		 * Low offset temperature threshold
+		 *
+		 * LVTS_OFFSETL
+		 *
+		 * Bits:
+		 *
+		 * 14-0 : Raw temperature for threshold
+		 */
+		pr_debug("%s: Setting low limit temperature interrupt: %d\n",
+			 thermal_zone_device_type(tz), new_low);
+		writel(raw_low, LVTS_OFFSETL(base));
+
+		if (new_high != INT_MAX) {
+			u32 raw_high = lvts_temp_to_raw(new_high, lvts_data);
+
+			/*
+			 * High offset temperature threshold
+			 *
+			 * LVTS_OFFSETH
+			 *
+			 * Bits:
+			 *
+			 * 14-0 : Raw temperature for threshold
+			 */
+			pr_debug("%s: Setting high limit temperature interrupt: %d\n",
+				 thermal_zone_device_type(tz), new_high);
+			writel(raw_high, LVTS_OFFSETH(base));
+		}
+	}
+
+	lvts_update_irq_mask(lvts_ctrl);
 
 	return 0;
 }
-- 
2.54.0 (Apple Git-157)




