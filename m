Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C3A760A2635
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 10:03:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q1TSgE96;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=a/pQ/tlU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Ny94aGyxNrtNvEQzNeLLMXbsaM5aQXh469ffTytYHPo=; b=Q1TSgE96FsB7Y/rANLkPkt/U+a
	izAIDfMEkjArby6JmAf3O+gmnCdYiEgWr+ZssgrXTeyR9aQ5bxi5cpjSUG2xS2bRtctRD59RUTkY/
	b1CtrmESpe7ac2uoNcLKEo/J0Ta9K6XW0dAzNP25BzeKr4iUijOw0lVCZlZrRsGGtZKKW/9lCI9mP
	cqRK3w/ROFq8Nndk70RH+GdEZkZYUQceK4dWel+8d1PLM8yjptEQ8n3CtOCqAT6J+VDDpPQIiKMdJ
	3f7/DfnWhNxVmyNM3xHOEh8XkHU8n9ijSYafw3x4eiDl4diO87DKzF7pY7QBsUORqHssq05xw//Gv
	2T64QBog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxTS-00000000LA3-342H;
	Fri, 11 Dec 2026 10:03:34 +0000
Received: from mailgw01.mediatek.com ([216.200.240.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxTO-00000000L4t-2ZIb;
	Fri, 11 Dec 2026 10:03:32 +0000
X-UUID: 1afcb3e8f54a11f1a36277631523a8d6-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=Ny94aGyxNrtNvEQzNeLLMXbsaM5aQXh469ffTytYHPo=;
	b=a/pQ/tlUsZ+dLLs5/hwhe+ZATlaCdwo+yKp1Wk62bJ6DPftzlRRlRY/d791wdabnqEYHFGFDAiVKvtt+UkA/pXY6r/gbior+SBVSjdr/QmLGbjlAvRAGU9oua5vt9oDJHwz/fzy1nX2fTYc9JOrvC7kbn2xUk+MsIa8kgPEr8s0=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:ecb4cf68-b4e9-4748-b12a-996cc373acf2,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:c597ae65-4590-48ff-b272-d50ba242e6dc,B
	ulkID:nil,BulkQuantity:0,SF:102|136|836|865|888|898,TC:-5,Content:0|15|50|
	99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,
	COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 1afcb3e8f54a11f1a36277631523a8d6-20261211
Received: from mtkmbs13n1.mediatek.inc [(172.21.101.193)] by mailgw01.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1463257704; Fri, 11 Dec 2026 03:03:25 -0700
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS09N1.mediatek.inc (172.21.101.35) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 18:03:23 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 11 Dec 2026 18:03:23 +0800
From: Trevor Wu <trevor.wu@mediatek.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Matthias
 Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>
CC: <linux-kernel@vger.kernel.org>, <linux-sound@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	Trevor Wu <trevor.wu@mediatek.com>, Weiyi Hsieh <weiyi.hsieh@mediatek.com>,
	David Cemin <dcemin@nvidia.com>
Subject: [PATCH 00/15] ASoC: mediatek: add MT8901 audio support
Date: Fri, 11 Dec 2026 18:03:05 +0800
Message-ID: <20261211100320.55882-1-trevor.wu@mediatek.com>
X-Mailer: git-send-email 2.45.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_020330_674568_E3FF17F0 
X-CRM114-Status: GOOD (  15.17  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds audio support for the MediaTek MT8901 SoC. The audio
front end (AFE) is described by ACPI and its memory interfaces are
connected to SoundWire links, so the series adds the AFE platform
driver, a SoundWire DAI, and a machine driver for boards whose codecs
are attached through SoundWire without a DSP.

Patches 1 to 4 add the per-memif and per-IRQ fields that the MT8901
needs to the common AFE code, which now also programs the memif
channel number register, so patches 2 to 4 drop the same write from
mt8188, mt8195 and mt8196.

Patches 5 to 12 add the AFE platform driver and its SoundWire DAI,
patch 13 the SoundWire machine driver, patch 14 the Kconfig and
Makefile rules and patch 15 the card SSID taken from the machine
parameters.

There is no build dependency on the series "soundwire: mediatek: add
MediaTek SoundWire master driver", which should be applied first. The
option of the machine driver depends on SOUNDWIRE_MTK, which that
series adds, so the machine driver can only be enabled once it is
applied.

The regmap of the AFE, registered with the name "afe", is also used by
the SoundWire manager driver of that series to access the SoundWire top
registers, which are part of the AFE register space. The SoundWire
registers are marked volatile in the regmap so that they are never
cached.

Trevor Wu (15):
  ASoC: mediatek: common: add memif and IRQ parameters
  ASoC: mediatek: mt8188: drop channel number register write
  ASoC: mediatek: mt8195: drop channel number register write
  ASoC: mediatek: mt8196: drop channel number register write
  ASoC: mediatek: mt8901: add register definitions
  ASoC: mediatek: mt8901: add channel merge support
  ASoC: mediatek: mt8901: add memif and IRQ helpers
  ASoC: mediatek: mt8901: add front-end DAIs
  ASoC: mediatek: mt8901: add mixer controls, DAPM widgets and routes
  ASoC: mediatek: mt8901: add memif data, regmap and IRQ handling
  ASoC: mediatek: mt8901: add SoundWire DAI
  ASoC: mediatek: mt8901: add probe
  ASoC: mediatek: mt8901: add SoundWire legacy machine driver
  ASoC: mediatek: mt8901: set the card SSID from the machine parameters
  ASoC: mediatek: mt8901: add Kconfig and Makefile

 sound/soc/mediatek/Kconfig                    |   28 +
 sound/soc/mediatek/Makefile                   |    1 +
 sound/soc/mediatek/common/mtk-afe-fe-dai.c    |    5 +
 sound/soc/mediatek/common/mtk-base-afe.h      |   15 +
 sound/soc/mediatek/mt8188/mt8188-afe-pcm.c    |   10 -
 sound/soc/mediatek/mt8195/mt8195-afe-pcm.c    |   11 -
 sound/soc/mediatek/mt8196/mt8196-afe-pcm.c    |    9 -
 sound/soc/mediatek/mt8901/Makefile            |    9 +
 sound/soc/mediatek/mt8901/mt8901-afe-clk.c    |   29 +
 sound/soc/mediatek/mt8901/mt8901-afe-clk.h    |   17 +
 sound/soc/mediatek/mt8901/mt8901-afe-common.h |   89 +
 sound/soc/mediatek/mt8901/mt8901-afe-pcm.c    | 1922 +++++++++++++++
 .../mediatek/mt8901/mt8901-dai-soundwire.c    |  231 ++
 sound/soc/mediatek/mt8901/mt8901-reg.h        | 2190 +++++++++++++++++
 .../mediatek/mt8901/mt8901-sdw-legacy-mach.c  |  614 +++++
 15 files changed, 5150 insertions(+), 30 deletions(-)
 create mode 100644 sound/soc/mediatek/mt8901/Makefile
 create mode 100644 sound/soc/mediatek/mt8901/mt8901-afe-clk.c
 create mode 100644 sound/soc/mediatek/mt8901/mt8901-afe-clk.h
 create mode 100644 sound/soc/mediatek/mt8901/mt8901-afe-common.h
 create mode 100644 sound/soc/mediatek/mt8901/mt8901-afe-pcm.c
 create mode 100644 sound/soc/mediatek/mt8901/mt8901-dai-soundwire.c
 create mode 100644 sound/soc/mediatek/mt8901/mt8901-reg.h
 create mode 100644 sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c


base-commit: 949040f170e5b846fbd9df581859d67de9fbebfa
-- 
2.45.2


