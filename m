Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E437606A69F
	for <linux-mediatek@archiver.kernel.org>; Thu,  3 Dec 2026 02:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TC+hM/6w;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jV2vtEBE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	Cc:To:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=y+TIcRvGJvu3Xj319lLSkAZqaqM/B6nZPJ3K7PsysMQ=; b=TC+hM/6wmf8TIR3ZtQj+NrnrXz
	rYvOOnLheVg2SEyXTL/B/PoXLSxAiO4FlhDGsaJAKp/ODPplU4mez4pTa6maY0aRm818z98a5ZLSs
	gh8creiGlvFubdL2eRaCdKJYtUPWLshjaOw3oG4BLk4WGxjC7rN2Us9jjiZyBJwrd/4DAnXFteo3F
	deBLTIIwKo5aUyyPIwzqUIew4gBLtYKGqaVUa61+CXWmLwhXiEBAsYkx6tu38whpuxynmopQChmT8
	054FxfWVduAJZFm7PJzHgqumVTEdgglz6g1BDI1WOU/C77nDATXA3hAUHX5HTt6Maa1Ufj2GTN1GV
	JXA35WNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwQb-0000000DDIb-2gWL;
	Thu, 03 Dec 2026 02:20:09 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwQS-0000000DD6r-3wj4;
	Thu, 03 Dec 2026 02:20:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 28FD26200A;
	Thu,  3 Dec 2026 02:20:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796264400;
	b=i8Cmf097brnzfJ+iZx7cIJsrHgtUa+bJK1a/cwYPEFV8BGlak4sY+Xs6XHmIwbq4R/kR
	 skxL4KmelT+n8Kd50TAieYY/j/ilCLSYlBGAiDDv0WW9Ose5KJuXjMV9isYDykBZ7wLwV
	 68bYhxx7X+PjxcsWCjXA1gJt4tdROSC1nHLYxJiukmGkXIJW4DSY3XQpcHFM3LSRRQ9AP
	 9FAG7CC3qmBE0SSsTo93AfHJwb7xvBT/Eqney9+UQZCrBkSK5X6zBT51pksENqfqOe2T3
	 QUaBlbj0NHVTmHTuc2tvcgDTxE6TnR7RA4vs8jw+BdxmSoZrV7SjGDDl/iCrcVK03RQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796264400;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=y+TIcRvGJvu3Xj319lLSkAZqaqM/B6nZPJ3K7PsysMQ=;
	b=08oAeYRb7B8JmBdNSB1bXUuVafHyjIYad4xCtSYdsaUSqtcF6lfr6gFh02nXX93m4s3o
	 S52kFRn2qs/P88KfTk+wHQeIYa3GKTb6aWeI9nYu0e775zYU6QhPKBAvqAocz3VRAtTo9
	 GsUfLPko5I9MdisHbhs50KaO6RFiPW7c6yR0MKi/J9I2eqCUsoc4wkYzVmU7M7NfSPU05
	 uHg54YUEnY///bzgI57ipgLp9jVohsoNuyASnvaqIu3xqENwUmwLh+zTeq6XAJtZZ6rxo
	 P7jJEtcPgoGnJ1lG4Lk+YY89+tGGgN0asnhaUBYW9uNcgLW+ctmp8i5ALanl6Vqt4Qw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1DE951F000C1;
	Thu,  3 Dec 2026 02:19:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796264399;
	bh=y+TIcRvGJvu3Xj319lLSkAZqaqM/B6nZPJ3K7PsysMQ=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=jV2vtEBE9Bd0ZYyJ4382NNfWQzuj6t42N8bjtetgiigEiK5wXiyldU+x6Vpz8g6Q/
	 G+ooIzDsinKfZloppcfxtPoMH3t1hml9rHvVJPR1kgO5L/DetrkxsClfNL8tlgRejy
	 chWiiK0ujOobegpxkyKFiCZcUABKc8xxNjuY9jNH1ZTMyw/PWBvqEV0lTbvmPose4f
	 gEbD42UYCnhb3TaMiL8rFmNj48klJRKr7Ry/QHarroqG+UQ5sfzg8crkEjwCNQvVpz
	 LbSuM8NjWb0Q1dJXe67oRPMhzFQodjwNZWeosWD8j4JG6oAH3FOdcYG5g1Lk1rVCe4
	 Xte/Nk7Z1NPeQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 705294F74C;
	Thu,  3 Dec 2026 02:19:57 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: daniel.lezcano@kernel.org, rafael@kernel.org, rui.zhang@intel.com, 
 lukasz.luba@arm.com
Cc: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
 bchihi@baylibre.com, nfraprado@collabora.com, linux-pm@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 phone-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/5] thermal/drivers/mediatek/lvts: CALSCALE, overflow,
 trip, and IRQ fixes
Date: Thu, 03 Dec 2026 02:19:56 +0000
Message-Id: <20261203021956.43607-1-iasnezhkov@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796264396; l=2832;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=OVJcWg25z3eiKMOip7EnCvyQ6Y6em+67cFDcvaADXTI=;
 b=Itx1W7ZgFjYvPpYzX1Dbu5tm08KB1m/bD2i4BpBzQF24d4HiQEe3qelnIgUbNulSwSuroFb9f
 02RvYx+GQ33Bue2LehVLyT2DgqA+9dByVh1K88QtQItfRruSwhDsdJj
X-Developer-Key: i=iasnezhkov@gmail.com; a=ed25519;
 pk=hQgXfiWi4ukk2jh4BHu1vRVhg9BUivo//AFp50AKMag=
X-Endpoint-Received: by B4 Relay for iasnezhkov@gmail.com/mindone2026 with
 auth_id=1643
X-Original-From: Ilia Snezhkov <iasnezhkov@gmail.com>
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This five-patch series fixes bugs in
drivers/thermal/mediatek/lvts_thermal.c:

1. Write LVTS_CALSCALE_CONF (0x300) to LVTS_CALSCALE instead of
   overwriting a local variable and discarding it.
2. Avoid 32-bit overflow, negative left shift, and unsigned wraparound
   in lvts_temp_to_raw_mt7988().
3. Serialize lvts_set_trips() with a per-controller spinlock_t so
   concurrent updates across sibling thermal zones cannot race on
   shared thresholds or LVTS_MONINT.
4. Recompute shared controller thresholds safely across sibling sensors
   (excluding INT_MAX from winning high_thresh, falling back to the
   next highest finite sibling on cooldown, matching low/high IRQ masks
   independently, skipping lvts_temp_to_raw(INT_MAX), and masking
   offset IRQs before writing LVTS_OFFSETL/LVTS_OFFSETH).
5. Check lvts_ctrl->sensors[i].tz before calling
   thermal_zone_device_update() in lvts_ctrl_irq_handler().

---
v1: https://lore.kernel.org/r/20261126005321.71799-1-iasnezhkov@gmail.com

Changes in v2:
- Split the INT_MAX trip handling out of patch 2/5 so patch 2/5 only
  fixes lvts_temp_to_raw_mt7988() (now returning 0 early when
  golden_temp_offset - temperature <= 0 to avoid shifting a negative
  s64) and corrected the golden_temp boundary example in its commit
  message (LVTS_GOLDEN_TEMP_MAX is 62, not 64).
- Added patch 4/5 combining the INT_MAX trip handling with full sibling
  threshold recomputation (lvts_recompute_thresh()), independent
  low/high IRQ mask matching, leaving LVTS_OFFSETH untouched when
  new_high == INT_MAX, and masking offset IRQs before writing
  LVTS_OFFSETL/LVTS_OFFSETH.
- Shortened patch subjects and normalized prefix to
  "thermal/drivers/mediatek/lvts:".

Testing note:
- Patches 1, 2, 3, and 5 were regression-tested on MT6789 hardware
  (iKKO MindOne, factory golden_temp = 60) in an out-of-tree port of
  lvts_thermal.c on ACK 6.18 (the unpopulated-tz IRQ path in patch 5
  was not directly triggered on this hardware).
- The exact lvts_temp_to_raw_mt7988() boundary cases and the patch 4/5
  lvts_recompute_thresh() / MMIO write-ordering state machine were
  verified in a host userspace test harness under ASan and UBSan, not
  directly on mainline hardware.

Found and drafted with an AI coding assistant.

Ilia Snezhkov (5):
  thermal/drivers/mediatek/lvts: write LVTS_CALSCALE in configure
  thermal/drivers/mediatek/lvts: fix 32-bit overflow in temp_to_raw
  thermal/drivers/mediatek/lvts: serialize lvts_set_trips() per ctrl
  thermal/drivers/mediatek/lvts: recompute shared trips and mask first
  thermal/drivers/mediatek/lvts: skip sensors without tz in IRQ

 drivers/thermal/mediatek/lvts_thermal.c | 220 +++++++++++++++---------
 1 file changed, 142 insertions(+), 78 deletions(-)

-- 
2.54.0 (Apple Git-157)




