Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 110D2606A325
	for <linux-mediatek@archiver.kernel.org>; Mon, 30 Nov 2026 14:21:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dy62pO5A;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=hVW1T3pX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Oc6RfhqKrDrmVx/sAYgCiuiYjfzC7/kZHchy1wdA1lU=; b=dy62pO5AyW6JwxHD11TWbVhIDf
	IkJ/xpo2gzMVtwnIcFdLw8H74jbAKbYqdnlPWUcZDJ+bas78gw9f/mpBg4fLBqNaZsg7GFtskfgR8
	JD+zDzYM03nLL2mrYH1BK1onDcjXKW03uEqee8+v5LJL6wZrJQ7Me/XxvFaNN07OZs0WmqJcsL/xA
	HEy2O3WtFrZBHs2A08TOnH/WxOgcGjOde70P+lZ/rSMUPx3qX++r0DkIQGrp+XM4WVcaEjEejnK7G
	BD77G6UFKfIEwCvQN0dq6Xlvt4GPIBwNTIWy2KrIjshdjacy8x66IOXrlu8sJlbyLQ0vUQHQiPlnA
	hvqn70jg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2G0-00000004rNy-39eW;
	Mon, 30 Nov 2026 14:21:28 +0000
Received: from mailgw01.mediatek.com ([216.200.240.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2Ff-00000004rE6-3NG5;
	Mon, 30 Nov 2026 14:21:18 +0000
X-UUID: 4203a9daecc911f1a36277631523a8d6-20261130
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=Oc6RfhqKrDrmVx/sAYgCiuiYjfzC7/kZHchy1wdA1lU=;
	b=hVW1T3pXhlIuaMMaRrEJDDNmMrIsB1jDnsNl9WeqeojHjj3ShRrR8fzsaZx8jKMX8JtithXhu8636U9De9AujnqoQZ18B01ysGRcPbBL5h/G0a+1velZzAqGkn/F6kGF5CdRdlM2tDnOcl8dEycbYlFMKN/XRGWC66TVT1OdtUU=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.21,REQID:a000c30d-f664-437b-bc03-07e0493a7b1e,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:b0318ac,CLOUDID:06fe431a-ae4c-4a2b-b1c4-72e411efd0c9,B
	ulkID:nil,BulkQuantity:0,SF:102|836|865|888|898,TC:-5,Content:0|15|50|99,E
	DM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0
	,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 4203a9daecc911f1a36277631523a8d6-20261130
Received: from mtkmbs11n2.mediatek.inc [(172.21.101.187)] by mailgw01.mediatek.com
	(envelope-from <shubham.paralikar@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 831659047; Mon, 30 Nov 2026 07:20:56 -0700
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 22:20:54 +0800
Received: from mediatek.com (10.233.130.16) by mtkmbs13n1.mediatek.inc
 (172.21.101.73) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Mon, 30 Nov 2026 22:20:54 +0800
Received: by mediatek.com (Postfix, from userid 10034982)
	id 03DF620267; Mon, 30 Nov 2026 22:20:54 +0800 (CST)
From: Shubham Paralikar <shubham.paralikar@mediatek.com>
To: Sean Wang <sean.wang@kernel.org>, Linus Walleij <linusw@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>
CC: Bartosz Golaszewski <brgl@kernel.org>, =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?=
	<ukleinek@kernel.org>, <Fred-WY.Chen@mediatek.com>,
	<Arnab.Layek@mediatek.com>, <linux-gpio@vger.kernel.org>,
	<linux-mediatek@lists.infradead.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>
Subject: [PATCH v5 0/1] pinctrl: mediatek: Add MT8901/MT8971 ACPI driver
Date: Mon, 30 Nov 2026 22:20:52 +0800
Message-ID: <20261130142053.189002-1-shubham.paralikar@mediatek.com>
X-Mailer: git-send-email 2.45.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_062108_047771_9F941928 
X-CRM114-Status: GOOD (  15.78  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

MT8901 and MT8971 boot with ACPI firmware and both describe their
GPIO/pinctrl controller with the same _HID, NVDA9221. The existing
MediaTek Paris pinctrl drivers only probe from devicetree, so neither
SoC gets pin control, GPIOs or EINT interrupts.

This patch adds pinctrl-mtk-acpi, a small ACPI probe helper for Paris
pin controllers, and two SoC drivers on top of it, pinctrl-mt8901 and
pinctrl-mt8971. Each driver matches NVDA9221 and passes its own SoC
data to the helper, which reads the "ChipId" from the controller's
vendor _DSD and returns -ENODEV when the device belongs to the other
SoC, so the matching driver binds.

It also extends the shared Paris, common-v2 and EINT code for ACPI and
for these SoCs: resources mapped by index, ACPI _AEI event interrupts,
fixed-stride pin register layouts and per-pin pull type registers
(MT8971), firmware-owned skip-listed EINTs (MT8971 PROCHOT), wake-event
EINTs, EINT-only virtual GPIOs and bus-hold bias.

Sorry for the delay since v4. v5 addresses Uwe's review and the
problems reported by the Sashiko AI review of v4. Most notably, Linux
now leaves the firmware-owned PROCHOT EINT completely alone (no D0EN,
mask or ack writes, no Linux IRQ), which also fixes the v4 known issue
of it being masked on suspend. The full changelog is in the patch.

AngeloGioacchino, v4 reworked the driver structure as you asked in your
v3 review (pinctrl-mtk-acpi helper, one driver and Kconfig symbol per
SoC, no ChipId table, no mtk-pinctrl.h). I would appreciate it if you
could take a look at v5.

For other MediaTek SoCs, EINT init now acks interrupts left pending by
firmware and sets D0EN only for EINTs present in the SoC's pin table,
using read-modify-write. No behaviour change is expected beyond that.

Built and tested on MT8901 and MT8971 hardware.

Shubham Paralikar (1):
  pinctrl: mediatek: Add MT8901/MT8971 ACPI driver

 drivers/pinctrl/mediatek/Kconfig              |   33 +-
 drivers/pinctrl/mediatek/Makefile             |    3 +
 drivers/pinctrl/mediatek/mtk-eint.c           |  286 +-
 drivers/pinctrl/mediatek/mtk-eint.h           |   15 +-
 drivers/pinctrl/mediatek/pinctrl-moore.c      |    7 +-
 drivers/pinctrl/mediatek/pinctrl-mt8901.c     | 1482 +++++++++++
 drivers/pinctrl/mediatek/pinctrl-mt8971.c     |  108 +
 drivers/pinctrl/mediatek/pinctrl-mtk-acpi.c   |  153 ++
 drivers/pinctrl/mediatek/pinctrl-mtk-acpi.h   |   17 +
 .../pinctrl/mediatek/pinctrl-mtk-common-v2.c  |  181 +-
 .../pinctrl/mediatek/pinctrl-mtk-common-v2.h  |   41 +
 drivers/pinctrl/mediatek/pinctrl-mtk-mt8901.h | 2296 +++++++++++++++++
 drivers/pinctrl/mediatek/pinctrl-mtk-mt8971.h | 1676 ++++++++++++
 drivers/pinctrl/mediatek/pinctrl-paris.c      |  125 +-
 drivers/pinctrl/mediatek/pinctrl-paris.h      |    2 +
 include/linux/gpio/driver.h                   |    5 +
 16 files changed, 6359 insertions(+), 71 deletions(-)
 create mode 100644 drivers/pinctrl/mediatek/pinctrl-mt8901.c
 create mode 100644 drivers/pinctrl/mediatek/pinctrl-mt8971.c
 create mode 100644 drivers/pinctrl/mediatek/pinctrl-mtk-acpi.c
 create mode 100644 drivers/pinctrl/mediatek/pinctrl-mtk-acpi.h
 create mode 100644 drivers/pinctrl/mediatek/pinctrl-mtk-mt8901.h
 create mode 100644 drivers/pinctrl/mediatek/pinctrl-mtk-mt8971.h


base-commit: adcad7f4e6332cff3d6d7165f41584899f598534
-- 
2.45.2


