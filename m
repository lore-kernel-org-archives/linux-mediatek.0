Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89CCB60A2601
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 09:29:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oB/3XATR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=mC2dT7Pk;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=LE2bsBuc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XeBE82Xd3Z/C55xoBv3rG1EKhgy8/4w2n46/jRXBPtY=; b=oB/3XATRSW4PS1Xv99cvPSz2e9
	CRn/jQKmEVQjjnXqUD3VLz0+UUOidON8EFIfkyvL08qemLmiUVNn35JnrGUvcaSEuTbtaKM7PsgcV
	iN2YtkVi55hMLrM01Xs3Dj1muL8n8fKYZImYsBvnqrUXRrDiviwKgybXVcUzHqUq8t5xU1yyU7Afj
	j+R3/TiyLR4nQgl+i7IV4sZANbNLxtmtLAIX5qLx/8LoJGFFgOzXvxOi22Ly7OhN8um4sFVttpq13
	vYEU6j27SdWymVSq9mHB/ZPV2ax4fTQ4mwmRMNtb/yJV8aOzi/HFOTnw31XMApIvi0wngp+DzotpY
	In8Ly9cg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbww1-00000000Dtk-0etO;
	Fri, 11 Dec 2026 09:29:01 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbww0-00000000DpR-0PXR;
	Fri, 11 Dec 2026 09:29:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Content-Transfer-Encoding
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=XeBE82Xd3Z/C55xoBv3rG1EKhgy8/4w2n46/jRXBPtY=; b=mC2dT7Pk9aT715Wx7iirFlUqnY
	I8HTPkSjDEmrz67uNZ/HPFKXTopXYBDYlxn2lEEZVZEZ6FjEz2SQtzc7ODmOP2kNUHo6Exj4n2hnV
	VUy/YNKf2X1CYh0EW8bVaNxjjHoMPIbAOZaQlavD0rEbyc8SdQtvxVZvYI/HjgASxrq2+u7BKS3TF
	08gItDGi5wDsjAjynrkuHjw1rt6ll29RvcD4Wa7iALs3lxx0KO8Rh39PNTH9GdWn6WT7wL6jAa2mz
	COgpKXrEdq+h8bUYYGi2Ojjoe/iE/BYgKqVJxMaTTuYVDA6jT8gvSzGKE2XcRa954pWAkQVE5MImp
	CAlrTC1Q==;
Received: from mailgw01.mediatek.com ([216.200.240.184])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwvv-00000002T8X-1pgL;
	Fri, 11 Dec 2026 09:28:58 +0000
X-UUID: 421a721cf54511f1a36277631523a8d6-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=XeBE82Xd3Z/C55xoBv3rG1EKhgy8/4w2n46/jRXBPtY=;
	b=LE2bsBucoXbG1Ve2GojNsGTtx419yoNZuxWjeIzMn55O/uTf4diOD+f5cXkRc/zJqiJGCT8nnru8bHe4iQriSmkOO73CCHyEamLo6MvwzIt2rQY/ZZ3JRmiNKidXhinkSwP//qjojq7yT7D5JeIUcXuSBlHlLTa6kFKTXuG+3sk=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:f7f25cf7-dfa7-4fb3-b0b2-a3e056170dc2,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:cd43ae65-4590-48ff-b272-d50ba242e6dc,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|836|865|888|898,TC:-5,Content:0|15|5
	0|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL
	:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 421a721cf54511f1a36277631523a8d6-20261211
Received: from mtkmbs10n2.mediatek.inc [(172.21.101.183)] by mailgw01.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 94589644; Fri, 11 Dec 2026 02:28:43 -0700
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 17:28:40 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 11 Dec 2026 17:28:40 +0800
From: Trevor Wu <trevor.wu@mediatek.com>
To: Vinod Koul <vkoul@kernel.org>, Bard Liao
	<yung-chuan.liao@linux.intel.com>, Pierre-Louis Bossart
	<pierre-louis.bossart@linux.dev>, Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
CC: <linux-kernel@vger.kernel.org>, <linux-sound@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	Trevor Wu <trevor.wu@mediatek.com>, Weiyi Hsieh <weiyi.hsieh@mediatek.com>,
	David Cemin <dcemin@nvidia.com>
Subject: [PATCH 12/12] soundwire: mediatek: add Kconfig and Makefile
Date: Fri, 11 Dec 2026 17:27:46 +0800
Message-ID: <20261211092750.47819-13-trevor.wu@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261211092750.47819-1-trevor.wu@mediatek.com>
References: <20261211092750.47819-1-trevor.wu@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_092855_868221_2A998674 
X-CRM114-Status: GOOD (  14.56  )
X-Spam-Score: -0.2 (/)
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

Add the SOUNDWIRE_MTK option and build the MediaTek SoundWire master
driver, including the MT8901 clock operations.

Signed-off-by: Trevor Wu <trevor.wu@mediatek.com>
---
 drivers/soundwire/Kconfig           | 12 ++++++++++++
 drivers/soundwire/Makefile          |  3 +++
 drivers/soundwire/mediatek/Makefile |  9 +++++++++
 3 files changed, 24 insertions(+)
 create mode 100644 drivers/soundwire/mediatek/Makefile

diff --git a/drivers/soundwire/Kconfig b/drivers/soundwire/Kconfig
index 196a7daaabdb..e3ac47c8dc27 100644
--- a/drivers/soundwire/Kconfig
+++ b/drivers/soundwire/Kconfig
@@ -57,6 +57,18 @@ config SOUNDWIRE_QCOM
 	  enable this config option to get the SoundWire support for that
 	  device
 
+config SOUNDWIRE_MTK
+	tristate "MediaTek SoundWire Master driver"
+	depends on SND_SOC && ACPI
+	select REGMAP
+	select SOUNDWIRE_GENERIC_ALLOCATION
+	select SND_SOC_ACPI
+	help
+	  SoundWire MediaTek Master driver.
+	  If you have an MediaTek platform which has a SoundWire Master then
+	  enable this config option to get the SoundWire support for that
+	  device.
+
 config SOUNDWIRE_GENERIC_ALLOCATION
 	tristate
 
diff --git a/drivers/soundwire/Makefile b/drivers/soundwire/Makefile
index e80a2c2cf3e7..9663e80501c5 100644
--- a/drivers/soundwire/Makefile
+++ b/drivers/soundwire/Makefile
@@ -36,3 +36,6 @@ obj-$(CONFIG_SOUNDWIRE_INTEL) += soundwire-intel.o
 #Qualcomm driver
 soundwire-qcom-y :=	qcom.o
 obj-$(CONFIG_SOUNDWIRE_QCOM) += soundwire-qcom.o
+
+#MediaTek driver
+obj-$(CONFIG_SOUNDWIRE_MTK) += mediatek/
diff --git a/drivers/soundwire/mediatek/Makefile b/drivers/soundwire/mediatek/Makefile
new file mode 100644
index 000000000000..908983145dbc
--- /dev/null
+++ b/drivers/soundwire/mediatek/Makefile
@@ -0,0 +1,9 @@
+# SPDX-License-Identifier: GPL-2.0-only
+#
+# Makefile for MediaTek SoundWire driver
+#
+
+ccflags-y := -I$(srctree)/drivers/soundwire
+
+soundwire-mtk-y := mtk-sdw.o mtk-sdw-top.o mtk-sdw-core.o mtk-sdw-mach.o mtk-sdw-clk.o mt8901-afe-clk.o
+obj-$(CONFIG_SOUNDWIRE_MTK) += soundwire-mtk.o
-- 
2.45.2


