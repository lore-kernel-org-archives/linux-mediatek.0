Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E6D8606A330
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:36:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Omi2xJLB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f0cckJTJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=T4afghdeb4oGkn/j6ZBoA79lm1r+Cz89z+4fvQK3AnM=; b=Omi2xJLBWIo7CiU5ICyzyqQ2pt
	02yHP959gr2GON+2pgPwyjTo3FsbSmNkge/d9d+YRuSuNTD1+FbeLc/ceZzQ6vIemvE/J2+08DQbl
	7ayWtGcQ1DYFc/M5o53QzqFtF50k7UcQ91YVhYuagq2RQzhO5gjdO1AFhAydskmjRt3+r3hw5mq+7
	8Cl4A7gktjtUmgqIryqfM+KjrBVEC4Y2dkOccqpQ4+s5xqvtJ8KoiCiVR2Ieze9TJ+nZHV+njV9nR
	ob+lTfYxbECH4CYHVcC0cpB4wNmF/bNTFN35Kev00DjXeNHwcHCNVlNR9G6DYThDiQgfErR0sEbnB
	NdBpF4wA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf3r-00000004Den-2DOU;
	Sun, 13 Dec 2026 08:36:03 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf1s-00000004Amr-3s2Y;
	Sun, 13 Dec 2026 08:34:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 46F736147D;
	Sun, 13 Dec 2026 08:34:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150839;
	b=pupLPYY5kUKFbTVJjRfOYz6cust18596c15qj42vfPiL7JdrhCPsvKpziHrYY6uVnPJt
	 eLQslfNoxcE3CfdzGDAbPv6rM+tkS5pi8GtjKXNtE+59Tq2QzKfUKSGHgO7epPEKESvKn
	 SG0ne8SHCMNFRlsX0hAVNaYIJWsrU7eSo7pSdZsSnY81vs77XOMkEuNfuM+WIKpmcI1ns
	 9jfYMJEnvbPnlh4UUUtEoi466zxwY5R3cuIzqTb6pTcBPsF1RMRSsW7qCLc1ffW5zWi5S
	 XaobAleXe7ek+qoRt2sqERVhMyvx+nxGZJ8RsnP9Mf0wSeC/w3OS1Eb0lvfvhrRoCZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150839;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=T4afghdeb4oGkn/j6ZBoA79lm1r+Cz89z+4fvQK3AnM=;
	b=0D9Hs0i+bt6JWJ254lXD09XUcLGfYk8TpUhQ6I1VUUM0XycGs1Y1tSnK8eJRg5ATM2IZ
	 mA2l/pnkoD0Sk8f4jJfuLNaBBbmaYERpMWuvdE2jJm6E05uBn4WwVye0EDmgdxz1f5rry
	 qOWbQFWu4RwvfFy+C6shs3Ykaxe1jgqnpXp/5aUgK7QnVujr2YOihYogsWg+Tuc+/4ku9
	 F1t5M3SPnvrvJZolLibCy5DSPi3EtBfpDXVmVeEuiruFlTtKha2egjsD7aduy1cBCADjM
	 MSgIfZFws/lqNiPGaRxXEDYm5BUauprtBUkuQxebpn8ZnOhRiQaVV7Vc6w8HUZD+0iA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 41A651F01562;
	Sun, 13 Dec 2026 08:33:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150839;
	bh=T4afghdeb4oGkn/j6ZBoA79lm1r+Cz89z+4fvQK3AnM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=f0cckJTJCTkh2OYDdVS1uP+K9paIF22tDYYtmHo1KTcWwEqivCouTa/VD3NzuwlxX
	 G8LFc1JTN4La2/ArEr2St3kXyD9u426emC21KfTbZ5JMIVWYSg4Trm8h7pTUzvGIZr
	 TOFliRyib7epjyXMUezzHh8xWSzAQXme1bUSVfuJ8hlEGbBmLWIX2jbWIYTiMMHrrx
	 I201rvOJkg24ou7w9uUTgJqLksdlO5X3BIKCx7PqdEXj/GBooYLJ5gvgTUutQswHwU
	 GlVy3ZGXC9aU1O/HT6dWF1byk7p50HqTv0ViZjdykqXvPguUlgxpVCT1BmJ7tIQG6U
	 7NjpINc63SPcw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C45895330B;
	Sun, 13 Dec 2026 08:33:58 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:58 +0530
Subject: [PATCH 2/5] dt-bindings: thermal: generic-adc-thermal: Allow
 #io-channel-cells
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-thermal-v1-2-0629a8ab2e4b@yahoo.com>
References: <20261213-aries-thermal-v1-0-0629a8ab2e4b@yahoo.com>
In-Reply-To: <20261213-aries-thermal-v1-0-0629a8ab2e4b@yahoo.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Balsam CHIHI <bchihi@baylibre.com>, Laxman Dewangan <ldewangan@nvidia.com>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150837; l=1063;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=Tou4ixmMgAxmjhtVi5Gu1MVNlc0O1iQT/5CK5J7Ab+w=;
 b=u4fxQcWixQRZnIDti4XBuoFA2Rif0RO+cGJ6WfNWyxUGevVb73FddPGVoRLG4YLCK3/cKIg1k
 TkCknCCHOfMCFuNv1p0aHpinZu34j+ATCMdP9QAqe4euTkiUNlNsvXM
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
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
Reply-To: venkat.yadlapati@yahoo.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_MSGID_YAHOO,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The generic ADC thermal driver registers an IIO device exposing the
temperature it computes, so other devices can consume it through
io-channels. Its nodes then need #io-channel-cells, which the binding
doesn't allow yet.

On the OnePlus Pad, this is how a charger can read the temperature of
the USB connector NTCs, to stop fast charging when it gets too hot.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 Documentation/devicetree/bindings/thermal/generic-adc-thermal.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/thermal/generic-adc-thermal.yaml b/Documentation/devicetree/bindings/thermal/generic-adc-thermal.yaml
index 12e6418dc24d..f93efb773f59 100644
--- a/Documentation/devicetree/bindings/thermal/generic-adc-thermal.yaml
+++ b/Documentation/devicetree/bindings/thermal/generic-adc-thermal.yaml
@@ -24,6 +24,9 @@ properties:
   '#thermal-sensor-cells':
     const: 0
 
+  '#io-channel-cells':
+    const: 0
+
   io-channels:
     maxItems: 1
 

-- 
2.56.1



