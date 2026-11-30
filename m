Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65338606A338
	for <linux-mediatek@archiver.kernel.org>; Mon, 30 Nov 2026 03:41:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OWrmxNyj;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=puFU+uSj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=u4BuZTp9PWmlUD3dO39CPQerUyHF/WVhBN0vIaV8Ilk=; b=OWrmxNyjwPedksee6lZCwO6znz
	lEAapjTxq9iguBT+kkoScOwNci6EE5nsrx0f79JaL4dYckp/2IziyJnmSMtX5/3OcdOnGbH3sje9D
	x3ks2/lha7+v3K4cmXRhmp/fopTqXwhTIAdvRu7eVbCAv4sz5GNtwCoZsAg2GUKATV0FDqCE1Rmmj
	tfp/JgNkPdTPAiwFtooXEzjlpYgd58CxQEeU3gDvMSdpaIzZlCFo8a8x5h++D2hMs+kxLx1OFooer
	CFQmdozsDSlbrfzszDD/2zmatYBLg9BTwC/AluU+rL92dFUHIDQ79ZxkElpueFLmbUiQwmMiDmafP
	d7nLDqFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXsGW-0000000394u-3dGG;
	Mon, 30 Nov 2026 03:41:20 +0000
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXsGU-0000000393K-3yxq;
	Mon, 30 Nov 2026 03:41:20 +0000
X-UUID: e3d0845eec6f11f1a170bf5142e12a73-20261129
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=u4BuZTp9PWmlUD3dO39CPQerUyHF/WVhBN0vIaV8Ilk=;
	b=puFU+uSjGNQi+yj/3i3n2oB5Fg+RASHCWdaqo3d5BwpOzmQBfk0C0xSa0z90oKS6d7ML/vcdNAUVzhyZhis8zGFVPkreyeAzHR6vanSBQFfsHmSBx/Sne+LwOb++9BRr/g6DXf8uMGUYSc8vsuP+3+HXUwXmsYt0kxRcgo0hlBE=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.21,REQID:ae37f8aa-1d4d-4f67-ab10-d7de648b6e0e,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:b0318ac,CLOUDID:e6f7f666-4b51-4c95-bb1b-80ac6aad9c96,B
	ulkID:nil,BulkQuantity:0,SF:102|836|865|888|898,TC:-5,Content:0|15|50|99,E
	DM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0
	,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: e3d0845eec6f11f1a170bf5142e12a73-20261129
Received: from mtkmbs13n1.mediatek.inc [(172.21.101.193)] by mailgw02.mediatek.com
	(envelope-from <faliang.wang@airoha.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1826655983; Sun, 29 Nov 2026 20:41:13 -0700
Received: from mtkmbs13n2.mediatek.inc (172.21.101.108) by
 mtkmbs11n1.mediatek.inc (172.21.101.185) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 11:41:10 +0800
Received: from mediatek.com (172.18.153.129) by mtkmbs13n2.mediatek.inc
 (172.21.101.73) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Mon, 30 Nov 2026 11:41:10 +0800
From: Faliang Wang <faliang.wang@airoha.com>
To: <netdev@vger.kernel.org>
CC: <lorenzo@kernel.org>, <andrew+netdev@lunn.ch>, <davem@davemloft.net>,
	<edumazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	Faliang Wang <faliang.wang@airoha.com>
Subject: [PATCH net 0/2] net: airoha: fix NPU mailbox and WLAN initialization
Date: Mon, 30 Nov 2026 11:41:04 +0800
Message-ID: <20261130034106.869059-1-faliang.wang@airoha.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_194118_996887_9AE450FE 
X-CRM114-Status: UNSURE (   7.57  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During automated reboot testing, NPU mailbox communication can fail
intermittently and prevent Wi-Fi from coming up.

This series contains two changes:

Write the function information to CTRL(3) before updating the message
counter in CTRL(2). This ensures that the function information is
written before the NPU is notified of a new message.

Retry WLAN initialization commands up to three total attempts, with
a 10-11 ms sleep between failed attempts. Apply the same retry handling
to the optional BA memory-region initialization command.

Faliang Wang (2):
  net: airoha: fix NPU mailbox notification ordering
  net: airoha: retry WLAN initialization commands

 drivers/net/ethernet/airoha/airoha_npu.c | 45 +++++++++++++++++-------
 1 file changed, 33 insertions(+), 12 deletions(-)


base-commit: e6474ead54b8acecb8b0462dde2d77f46d2b7dc1
-- 
2.43.0


