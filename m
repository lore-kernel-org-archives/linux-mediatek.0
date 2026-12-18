Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E603606A686
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 05:45:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2x2UXtWl;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=lyDHmvNr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=mKHjeD40Z1M8ha91eg/1Aahp1xUGWvQggxMRnAmWeLg=; b=2x2UXtWlCLfOPxP33DulTCNgw7
	h362oFtAU0gyXqSHk6B6ePH9jLFp1p634E9dn029W9z875Opv2ZkEHtJxSuqgyRbeDt6Gu/jGKjJf
	3bAWmFHnagyF9NokxTSoqVuhRn2os4BGumJqWyOoEHBf9ZV2FZTS2x9/ml3/iSSYWLtNhngBIzzTu
	kABVU7fisLU+YO8G4NHPs9iM/YBs0OlXTgfqhyc1nb9szHzpSWnHlcmtTrGDxH2gc402128DmiZSs
	Q9WZoaw+68i+5c4hNZeL2pGBqI4PhLexWEqr+RJZnYJub5D9Hw7fAtMuYlitNDxdm/5qIyLNLWtnm
	gofTXsDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQmj-00000001FXE-0Cqz;
	Fri, 18 Dec 2026 05:45:41 +0000
Received: from mailgw01.mediatek.com ([216.200.240.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQmg-00000001FVs-2QFE
	for linux-mediatek@lists.infradead.org;
	Fri, 18 Dec 2026 05:45:39 +0000
X-UUID: 3c372154faa611f1a36277631523a8d6-20261217
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=mKHjeD40Z1M8ha91eg/1Aahp1xUGWvQggxMRnAmWeLg=;
	b=lyDHmvNr32R1wTz6I9rwA6+Uq4svSk+4HxBzRo9mv85IB+pHtRpZSkefutnPWYe+TphNFf6lv0GEHZMajytaHnjDauFrkTukuCQbDgAi3Uc314iToP9C6ywyPQaahdzMh3kJJ4fG+O88YZSKbVbjlpEoFNJmJMf+pn/k5TE+CJQ=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:10186f45-d7db-4db3-95b4-ae29f28478ac,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:c9ff79d4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,SF:102|160|836|865|888|898,TC:-5,Content:0|15|50|
	99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0
	,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 3c372154faa611f1a36277631523a8d6-20261217
Received: from mtkmbs09n1.mediatek.inc [(172.21.101.35)] by mailgw01.mediatek.com
	(envelope-from <chris.lu@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 714440084; Thu, 17 Dec 2026 22:45:30 -0700
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 13:45:28 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 18 Dec 2026 13:45:28 +0800
From: Chris Lu <chris.lu@mediatek.com>
To: Marcel Holtmann <marcel@holtmann.org>, Johan Hedberg
	<johan.hedberg@gmail.com>, Luiz Von Dentz <luiz.dentz@gmail.com>
CC: Sean Wang <sean.wang@mediatek.com>, Will Lee <will-cy.Lee@mediatek.com>,
	SS Wu <ss.wu@mediatek.com>, linux-bluetooth
	<linux-bluetooth@vger.kernel.org>, linux-kernel
	<linux-kernel@vger.kernel.org>, linux-mediatek
	<linux-mediatek@lists.infradead.org>, Chris Lu <chris.lu@mediatek.com>
Subject: [PATCH v3 0/3] Bluetooth: btmtk: Faster firmware download over USB bulk
Date: Fri, 18 Dec 2026 13:45:23 +0800
Message-ID: <20261218054527.3459451-1-chris.lu@mediatek.com>
X-Mailer: git-send-email 2.45.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_214538_835972_63180C79 
X-CRM114-Status: UNSURE (   8.92  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Download the MediaTek ROM patch sections that are marked as bulk mode over the
bulk OUT endpoint instead of 250-byte WMT commands, which roughly halves the
device setup time on MT7922. Patch 2 makes the setup-time transfers safe
against a concurrent system suspend, so that the bulk download in patch 3 is
anchored from the start.

Changes in v3:
 - Add patch 2 (suspend handling, in reply to the review of v2) ahead of the
   bulk download, which is now patch 3
 - Reword the suspend note in the bulk download patch

Changes in v2:
 - Hold a runtime PM reference during bulk download
 - Check the WMT END status

Chris Lu (3):
  Bluetooth: btmtk: Move the UHW register helpers up
  Bluetooth: btmtk: Keep setup transfers from racing with suspend
  Bluetooth: btmtk: Download firmware sections over the USB bulk
    endpoint

 drivers/bluetooth/btmtk.c      | 409 ++++++++++++++++++++++++++++-----
 drivers/bluetooth/btmtk.h      |  72 ++++++
 drivers/bluetooth/btmtksdio.c  |   3 +-
 drivers/bluetooth/btusb_main.c |  35 +++
 4 files changed, 460 insertions(+), 59 deletions(-)

-- 
2.45.2


