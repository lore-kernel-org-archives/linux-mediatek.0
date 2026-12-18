Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E53D2606A68F
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 05:02:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gK0UPCRQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FCHUdXZ7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TI2pivau6pNrDPKEmOGXyuPYzFq4/kvd3ZCsORYTFTo=; b=gK0UPCRQxO6v+5DLW+azxnr3BI
	43ihRh3FG3MgoWXu00TtMoPS9ZxN7uNC2YyXlLRIL+9l1zeUdC5gORWc5Qcbvn4P8yKEo7K5c6D+f
	GJEJ7YVX5eVCLkfOs09OwCDGK4ZIV1bl2RPHoZwY9BLQQ8U5KP75PuBQi99VDNzm2ptG1qTiE1v1l
	KReSf6g94UH38xGzgrHA+eO76EDPTZ2VEE7uZD/DDoG2wp1yK3cgFUxfKXKVu72A9lLVzrEm56GwL
	Ie9vf27k3TFygBEcRPlhvjnyrOydf86MTDiEERa65F6F42VCu9iquZ+DeEhv0zMNrcWKQrBQ5bLOw
	o4T1s1dQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQ6s-00000001Cd2-0TYX;
	Fri, 18 Dec 2026 05:02:26 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQ6q-00000001CaK-2DJR;
	Fri, 18 Dec 2026 05:02:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 430A845A10;
	Fri, 18 Dec 2026 05:02:24 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797570144;
	b=vGE+Fz6FAf4Y5WF35c6MBYjuVxOtfPSbKGRqMduI0lt8g472Z3SC84VRpzij+9ny4XSM
	 4Y8PFp0Dawdye7qCMnEdSx1s2WxWeDHYRx7/RhE0wk/m1J9RmA4EZKm4WwIGyW0voMWsm
	 vWadn+XvtNV1WPk/01/Mi58O2p4d1mossvykHr8GIFidXJd2zZMSSXfZbJOoQJIr+Jcf0
	 eFdQAS0jMFwT3bGtA97JIBeIQdOiy0p1MVbNgbgDVG+rm6wZU5zi+byx3sWR9oa0MjWs7
	 cMPe9vCGGFgZKx+lVfK+W36JHsdqukoiw96EEBlIfhANzMm4LkRMhYUE55UTGe9nEDg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797570144;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TI2pivau6pNrDPKEmOGXyuPYzFq4/kvd3ZCsORYTFTo=;
	b=bAjqY75KNoNVxIPZuZ3LeTPILCSnmbeVa4TlqhXagLfumLXi9LqsxiUTUXu8HkwGTUGs
	 F5RwEGHI+ysIu4R3KuAZIysg3ZNefGG18bjvvPUUJJ/iTj3Gu1Kxh41a+9hCiukgJ0lvs
	 mvfuJIzAyuCXPRJvmQhq8YnNu4K7yIXZfZ5c8avBIGxoayFmuY76BnBSj5e/W2cYvqdR4
	 ZBaNeRYMIitDbLyqqexZcJCtB7wf9jYYzKHSwUmLms5JFDItNji5rMRmHlhAXsdnCA+8n
	 Oc/LY92/w+Pc+IdnsKNjPiAOgxBQ8iGfEIfoCPWKuDlAhJ5vm8bmzM5glMLDBT1zvGw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 87C071F000DA;
	Fri, 18 Dec 2026 05:02:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797570144;
	bh=TI2pivau6pNrDPKEmOGXyuPYzFq4/kvd3ZCsORYTFTo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FCHUdXZ7eZkbOfOHJos3jj2sSlQQd/cEWWgpSpvN3HYQkfKKb3/i4TksRS7fiF/Wg
	 wQioUlfau6MxoAMd/yd+cbtJZ8CdvWXkLF80l5smijyBPchuLav+DiMngrbSdSMqod
	 68fAaCIdRoNP4HHOuikKQgSruWzgOXS2C8qWRi4lxuPAijhYXq0+Qya5HpasQNDggN
	 ZtZg8Zdv1bV0JAm4VcWMFqgp2MMtcdSK6YcFadF7k2KLc6mbBTgsYlma6fQe3TYcRO
	 8MAgRSh4kYcwkGb3X8f5HcGFRV2uSnPVMnrZYl4O3DLfsmiDjd5H4aIKRVZ7kf3Qrv
	 OSzXVj5HACyKw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0CF64495F3;
	Fri, 18 Dec 2026 05:02:23 +0000 (UTC)
From: Haipeng Lin via B4 Relay <devnull+jimmie.lin.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 00:02:12 -0500
Subject: [PATCH 6/6] arm64: dts: mediatek: add Motorola Moto Pad 2026
 (sycamore)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-b4-mt6835-minimal-v1-6-3020a777e8e6@gmail.com>
References: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com>
In-Reply-To: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-watchdog@vger.kernel.org, Haipeng Lin <jimmie.lin@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797570141; l=2039;
 i=jimmie.lin@gmail.com; s=20261011; h=from:subject:message-id;
 bh=f26xWelbtUutd260Y8RYRcyoZGZzgb4lUBUjHaGNzFo=;
 b=TC0WQPHzeWIBXrjglBVe14Pm5FESJwvVqWn7Zq4snT3PzvLvzo74830Ll1BcDl6EyzbraU/hv
 Iv0SjRCdx6XAA28zpnyjbGRaor+fXCNYa9dJP+Qp8zt0VJErdwfqANW
X-Developer-Key: i=jimmie.lin@gmail.com; a=ed25519;
 pk=3KDRF1RQ/9A7ZUVTdRVEZnVrGltdmq1bRocsOYeXezI=
X-Endpoint-Received: by B4 Relay for jimmie.lin@gmail.com/20261011 with
 auth_id=1164
X-Original-From: Haipeng Lin <jimmie.lin@gmail.com>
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
Reply-To: jimmie.lin@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Haipeng Lin <jimmie.lin@gmail.com>

Add the initial board devicetree for the Motorola Moto Pad 2026
(XT2575), an MT6835 tablet with 8 GiB of RAM manufactured by Lenovo
under the codename "sycamore".

Describes the board and its memory node. The bootloader updates the
memory node at boot with the detected DRAM layout.

Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
---
 arch/arm64/boot/dts/mediatek/Makefile              |  1 +
 .../boot/dts/mediatek/mt6835-lenovo-sycamore.dts   | 22 ++++++++++++++++++++++
 2 files changed, 23 insertions(+)

diff --git a/arch/arm64/boot/dts/mediatek/Makefile b/arch/arm64/boot/dts/mediatek/Makefile
index a86fb313b1a9..fd33d1de83c7 100644
--- a/arch/arm64/boot/dts/mediatek/Makefile
+++ b/arch/arm64/boot/dts/mediatek/Makefile
@@ -6,6 +6,7 @@ dtb-$(CONFIG_ARCH_MEDIATEK) += mt6795-evb.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6795-sony-xperia-m5.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6797-evb.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6797-x20-dev.dtb
+dtb-$(CONFIG_ARCH_MEDIATEK) += mt6835-lenovo-sycamore.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt7622-rfb1.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt7622-bananapi-bpi-r64.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt7981b-cudy-wr3000-v1.dtb
diff --git a/arch/arm64/boot/dts/mediatek/mt6835-lenovo-sycamore.dts b/arch/arm64/boot/dts/mediatek/mt6835-lenovo-sycamore.dts
new file mode 100644
index 000000000000..1856789602ef
--- /dev/null
+++ b/arch/arm64/boot/dts/mediatek/mt6835-lenovo-sycamore.dts
@@ -0,0 +1,22 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+/*
+ * Motorola Moto Pad (2026) (XT2575, Lenovo codename "sycamore").
+ *
+ * Copyright (c) 2026 Haipeng Lin <jimmie.lin@gmail.com>
+ */
+
+/dts-v1/;
+
+#include "mt6835.dtsi"
+
+/ {
+	model = "Motorola Moto Pad (2026) (XT2575)";
+	compatible = "lenovo,sycamore", "mediatek,mt6835";
+	chassis-type = "tablet";
+
+	/* 8 GiB. This node is updated by the bootloader at boot. */
+	memory@40000000 {
+		device_type = "memory";
+		reg = <0 0x40000000 2 0>;
+	};
+};

-- 
2.56.1



