Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CA51606A331
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 10:04:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YoZ9Tytd;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=S1yn2cbT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QxsZYiubEo/bxF8dgGFrDrN/dhYg5l7Zk2oAmMScnYs=; b=YoZ9TytdZRJQCVLZ+4XKtK/Gnv
	Za/yzxyesjlxz4ng7Z+4xrwkWjmFtaiO9XSycJPb3sUt/NkW4Fp0Brd2LIA2oi5jkikbtt8D40lRf
	Q2WNLX8OyjzH/aZr3+qcvLos8xmcZURtnBP+h+A+7OVgho8V/nwKzptqavJqHkkvr640jrOyL8PU+
	aWcZ0J7RvWU0wTLJCHOUIyH3AOmZhDh4C1KuIyxKHoclDgFhM3wzrwULjV2nPdxoLth49DNSwdWCi
	IyOpOJKVjCHx3XS1HRH8SaJUip5m3d+jlESIsAXm2PPG2lK/4e68zNJAJwJwGExV5+HzS5nDiQYlA
	kUWxB3Vg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxTv-00000000Ldq-3gsb;
	Fri, 11 Dec 2026 10:04:03 +0000
Received: from mailgw01.mediatek.com ([216.200.240.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxTR-00000000L87-1wr3;
	Fri, 11 Dec 2026 10:03:36 +0000
X-UUID: 1d37b5aef54a11f1a36277631523a8d6-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=QxsZYiubEo/bxF8dgGFrDrN/dhYg5l7Zk2oAmMScnYs=;
	b=S1yn2cbT9ZQaNZRiMmv4d0wEwlNnPKmvPDPYb1hLUoIL/Xn7yfS5eXBzl/EMN4P7Rm0D2wsaaljG7e/6lrTz6LTOsZ5wdUlJim1Kt0btp35D6h+ObncfYFjUGUbM5K+R3h3VNON+CkRqSOxgUhXhF/NfhlNxpcGQlWgFmXHfvqY=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:c54cd4f1-45d9-4bdb-81eb-f048252de4ce,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:8a97accc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|836|865|888|898,TC:-5,Content:0|15|5
	0|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL
	:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 1d37b5aef54a11f1a36277631523a8d6-20261211
Received: from mtkmbs10n2.mediatek.inc [(172.21.101.183)] by mailgw01.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 598298860; Fri, 11 Dec 2026 03:03:29 -0700
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs13n1.mediatek.inc (172.21.101.193) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 18:03:25 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 11 Dec 2026 18:03:25 +0800
From: Trevor Wu <trevor.wu@mediatek.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Matthias
 Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>
CC: <linux-kernel@vger.kernel.org>, <linux-sound@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	Trevor Wu <trevor.wu@mediatek.com>, Weiyi Hsieh <weiyi.hsieh@mediatek.com>,
	David Cemin <dcemin@nvidia.com>
Subject: [PATCH 15/15] ASoC: mediatek: mt8901: add Kconfig and Makefile
Date: Fri, 11 Dec 2026 18:03:20 +0800
Message-ID: <20261211100320.55882-16-trevor.wu@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261211100320.55882-1-trevor.wu@mediatek.com>
References: <20261211100320.55882-1-trevor.wu@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_020333_555373_ECFD259E 
X-CRM114-Status: GOOD (  16.36  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the Kconfig options and Makefile rules to build the MT8901 AFE
platform driver and the SoundWire legacy machine driver.

The machine driver builds on the MediaTek SoundWire manager driver,
which provides SOUNDWIRE_MTK.

Signed-off-by: Trevor Wu <trevor.wu@mediatek.com>
---
 sound/soc/mediatek/Kconfig         | 28 ++++++++++++++++++++++++++++
 sound/soc/mediatek/Makefile        |  1 +
 sound/soc/mediatek/mt8901/Makefile |  9 +++++++++
 3 files changed, 38 insertions(+)
 create mode 100644 sound/soc/mediatek/mt8901/Makefile

diff --git a/sound/soc/mediatek/Kconfig b/sound/soc/mediatek/Kconfig
index ff2869641a35..b294f8548737 100644
--- a/sound/soc/mediatek/Kconfig
+++ b/sound/soc/mediatek/Kconfig
@@ -418,4 +418,32 @@ config SND_SOC_MT8196_NAU8825
 	  Select Y if you have such device.
 	  If unsure select "N".
 
+config SND_SOC_MT8901
+	tristate "ASoC support for MediaTek MT8901 chip"
+	depends on (ARCH_MEDIATEK && ACPI) || COMPILE_TEST
+	select SND_SOC_MEDIATEK
+	help
+	  This adds ASoC platform driver support for MediaTek MT8901 chip
+	  that can be used with other codecs.
+	  Select Y if you have such device.
+	  If unsure select "N".
+
+config SND_SOC_MT8901_LEGACY_SDW_MACH
+	tristate "ASoC Audio driver for MT8901 SoundWire machine"
+	depends on SND_SOC_MT8901 && ACPI
+	depends on SOUNDWIRE_MTK
+	select SND_SOC_SDW_UTILS
+	select SND_SOC_RT712_SDCA_SDW
+	select SND_SOC_RT712_SDCA_DMIC_SDW
+	select SND_SOC_RT1320_SDW
+	select SND_SOC_CS35L56_SDW
+	select MFD_CS42L43_SDW
+	select SND_SOC_CS42L43
+	select SND_SOC_CS42L43_SDW
+	help
+	  This adds support for Legacy(No DSP) sound card for MediaTek
+	  MT8901 boards.
+	  Select Y if you have such device.
+	  If unsure select "N".
+
 endmenu
diff --git a/sound/soc/mediatek/Makefile b/sound/soc/mediatek/Makefile
index 54522e1fa016..2d6fbdde88a7 100644
--- a/sound/soc/mediatek/Makefile
+++ b/sound/soc/mediatek/Makefile
@@ -13,3 +13,4 @@ obj-$(CONFIG_SND_SOC_MT8195) += mt8195/
 obj-$(CONFIG_SND_SOC_MT8365) += mt8365/
 obj-$(CONFIG_SND_SOC_MT8189) += mt8189/
 obj-$(CONFIG_SND_SOC_MT8196) += mt8196/
+obj-$(CONFIG_SND_SOC_MT8901) += mt8901/
diff --git a/sound/soc/mediatek/mt8901/Makefile b/sound/soc/mediatek/mt8901/Makefile
new file mode 100644
index 000000000000..4f8b793b3df1
--- /dev/null
+++ b/sound/soc/mediatek/mt8901/Makefile
@@ -0,0 +1,9 @@
+# SPDX-License-Identifier: GPL-2.0
+
+snd-soc-mt8901-afe-y := \
+	mt8901-afe-clk.o \
+	mt8901-afe-pcm.o \
+	mt8901-dai-soundwire.o
+
+obj-$(CONFIG_SND_SOC_MT8901) += snd-soc-mt8901-afe.o
+obj-$(CONFIG_SND_SOC_MT8901_LEGACY_SDW_MACH) += mt8901-sdw-legacy-mach.o
-- 
2.45.2


