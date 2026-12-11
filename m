Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBFA5606A680
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 09:28:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l9Zgai7L;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=dd1D3xHT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=UnxagpTw+pMjfdu2V7GvE0XetVhZCv3h6zXvs5fHz94=; b=l9Zgai7LEgCCLVTQHzXc1Z5+i4
	wdfSm9IASaKvIradpOB3hoogzPk+5TJdhH30w8p72HIEdPeQpRgoyYimxEhqyWtiZWPh4ERrX9J70
	mOFhn+dTL3UxW55XhWaaWiMSpZGYiNu084G3FUjydFn+wgaR8zY6Q5y/v9wh2TUzN2J12fgfRWMx1
	XYbTiCQVywkLlGjkaWFDIXswexZ0sL/Lw6z95eVUgRly6UaCuz2H61M6ATFbf0xnGQbw7kIiJSyh1
	ry9P++zgMk0yqWilIOVFhwyZB5hXLYknROSgPxPMTUvIAyv/LTCMy3RhRzPBNtMQIYcmjVdQRq+WN
	oaImfB/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwvn-00000000DZO-1bEw;
	Fri, 11 Dec 2026 09:28:47 +0000
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwvk-00000000DXW-3uAW;
	Fri, 11 Dec 2026 09:28:46 +0000
X-UUID: 40d51484f54511f1a170bf5142e12a73-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=UnxagpTw+pMjfdu2V7GvE0XetVhZCv3h6zXvs5fHz94=;
	b=dd1D3xHTal8p/VAHNB47cmVqwWrTdwrh9dVIQE/zxd5wdJS1tU413rfyhc+fS/GUxXScTvIHV1DICcc1ztPQGQRiOzwTXIzPGdIpl2F84bN+jPFS3SqAMDq6VLZiz8chyEIgnpqSQaU4yXh+jQwWsqRfH+GdMK9gBaLktbrvhxs=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:5bce9595-cb9d-427c-b131-a66f1c0e3489,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:bc43ae65-4590-48ff-b272-d50ba242e6dc,B
	ulkID:nil,BulkQuantity:0,SF:102|836|865|888|898,TC:-5,Content:0|15|50|99,E
	DM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI
	:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 40d51484f54511f1a170bf5142e12a73-20261211
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw02.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1673516614; Fri, 11 Dec 2026 02:28:41 -0700
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs13n1.mediatek.inc (172.21.101.193) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 17:28:38 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 11 Dec 2026 17:28:38 +0800
From: Trevor Wu <trevor.wu@mediatek.com>
To: Vinod Koul <vkoul@kernel.org>, Bard Liao
	<yung-chuan.liao@linux.intel.com>, Pierre-Louis Bossart
	<pierre-louis.bossart@linux.dev>, Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
CC: <linux-kernel@vger.kernel.org>, <linux-sound@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	Trevor Wu <trevor.wu@mediatek.com>, Weiyi Hsieh <weiyi.hsieh@mediatek.com>,
	David Cemin <dcemin@nvidia.com>
Subject: [PATCH 00/12] soundwire: mediatek: add MediaTek SoundWire master driver
Date: Fri, 11 Dec 2026 17:27:34 +0800
Message-ID: <20261211092750.47819-1-trevor.wu@mediatek.com>
X-Mailer: git-send-email 2.45.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_012844_994162_2938A507 
X-CRM114-Status: GOOD (  16.98  )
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

This series adds the SoundWire master driver for the SoundWire manager
of the MediaTek MT8901 SoC. The manager is described by ACPI, and the
driver registers an ASoC component with DAIs for its data ports, so
that codecs on the links are reached through ASoC PCM streams.

Patches 1 to 4 add the controller core, patch 5 the top block control,
patch 6 the codec combination tables, patches 7 to 11 the master driver
and patch 12 the Kconfig and Makefile rules.

The manager shares the register space of the MT8901 audio front end
(AFE). It finds the AFE device by its ACPI HID and uses the regmap
named "afe" that the AFE driver registers, so its probe is deferred
until that driver has bound. The AFE driver is sent as the separate
series "ASoC: mediatek: add MT8901 audio support". There is no build
dependency between the two series, and this one should be applied
first.

The manager is based on the Cadence SoundWire IP, and its master control
port registers largely follow the Cadence layout. This driver still does
not use cadence_master.c, because the control flow verified on this SoC
differs from what that code provides to its existing users. The flow in
cadence_master.c might work on this SoC as well, but checking every aspect
of it here would take significant effort. Supporting the verified flow in
cadence_master.c would need many new options in shared code that I cannot
test with its other users. Keeping the IP control in a separate file avoids
disrupting them, and also makes it easier to follow any future
customization of the IP by MediaTek.

Trevor Wu (12):
  soundwire: mediatek: add common definitions and core register access
  soundwire: mediatek: add bus properties and port configuration
  soundwire: mediatek: add slave status and interrupt handling
  soundwire: mediatek: add hardware init and reset
  soundwire: mediatek: add SoundWire top control
  soundwire: mediatek: add machine selection tables
  soundwire: mediatek: add ACPI property parsing and link setup
  soundwire: mediatek: add MT8901 clock operations
  soundwire: mediatek: add ASoC DAI operations
  soundwire: mediatek: add ASoC component
  soundwire: mediatek: add platform driver
  soundwire: mediatek: add Kconfig and Makefile

 drivers/soundwire/Kconfig                   |   12 +
 drivers/soundwire/Makefile                  |    3 +
 drivers/soundwire/mediatek/Makefile         |    9 +
 drivers/soundwire/mediatek/mt8901-afe-clk.c |  126 ++
 drivers/soundwire/mediatek/mt8901-afe-clk.h |   39 +
 drivers/soundwire/mediatek/mtk-sdw-clk.c    |   75 ++
 drivers/soundwire/mediatek/mtk-sdw-clk.h    |   24 +
 drivers/soundwire/mediatek/mtk-sdw-common.h |   93 ++
 drivers/soundwire/mediatek/mtk-sdw-core.c   | 1037 +++++++++++++++++
 drivers/soundwire/mediatek/mtk-sdw-core.h   |  262 +++++
 drivers/soundwire/mediatek/mtk-sdw-mach.c   |  537 +++++++++
 drivers/soundwire/mediatek/mtk-sdw-mach.h   |   20 +
 drivers/soundwire/mediatek/mtk-sdw-top.c    |  304 +++++
 drivers/soundwire/mediatek/mtk-sdw-top.h    |  137 +++
 drivers/soundwire/mediatek/mtk-sdw.c        | 1144 +++++++++++++++++++
 drivers/soundwire/mediatek/mtk-sdw.h        |   37 +
 16 files changed, 3859 insertions(+)
 create mode 100644 drivers/soundwire/mediatek/Makefile
 create mode 100644 drivers/soundwire/mediatek/mt8901-afe-clk.c
 create mode 100644 drivers/soundwire/mediatek/mt8901-afe-clk.h
 create mode 100644 drivers/soundwire/mediatek/mtk-sdw-clk.c
 create mode 100644 drivers/soundwire/mediatek/mtk-sdw-clk.h
 create mode 100644 drivers/soundwire/mediatek/mtk-sdw-common.h
 create mode 100644 drivers/soundwire/mediatek/mtk-sdw-core.c
 create mode 100644 drivers/soundwire/mediatek/mtk-sdw-core.h
 create mode 100644 drivers/soundwire/mediatek/mtk-sdw-mach.c
 create mode 100644 drivers/soundwire/mediatek/mtk-sdw-mach.h
 create mode 100644 drivers/soundwire/mediatek/mtk-sdw-top.c
 create mode 100644 drivers/soundwire/mediatek/mtk-sdw-top.h
 create mode 100644 drivers/soundwire/mediatek/mtk-sdw.c
 create mode 100644 drivers/soundwire/mediatek/mtk-sdw.h


base-commit: d9ea256ee889f3db9f0bd07ce5d114ce92e31b4f
-- 
2.45.2


