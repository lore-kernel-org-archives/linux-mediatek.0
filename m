Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B41EA606A31F
	for <linux-mediatek@archiver.kernel.org>; Thu, 31 Dec 2026 08:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NxYQPO/A;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=KOjfjp67
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=C+CX9lzrPD7XwaB+Mix3jUcsaI9tR7e5N6lUXLj8GKk=; b=NxYQPO/AKHjy8GTZNgXgTbxaSr
	iC8nHuKeo1sG2dWaPO3BZLGu9DtiocBwY33Qr6ghVRMm8KWzKPpXXR60ejpiieYspmz84baSIRJM/
	6Do1AkQud/vsze54INLZaEo30jVqyiT6cUoDE7C786czGWyTWgmJxNeBIp+b13bnXEhJ7Dx8dDBHG
	CCKliNG93z57sObPlvIHv/GFMlbo+a7ZCKpvOuvH/qBW43ppDxXWIV4bly/ny4LAHmzWgTgaan2uj
	oikbvtV4Q4DdZ4zFPS0YqL3WtCQnboaa1QTsp/TXrSpDepJRdXL632xf/S3GYv7+7allssKhGFtoO
	8HSMIamQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjB9w-0000000728t-1uoe;
	Thu, 31 Dec 2026 08:05:16 +0000
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjB9u-0000000728U-4497
	for linux-mediatek@lists.infradead.org;
	Thu, 31 Dec 2026 08:05:16 +0000
X-UUID: e458e79c04f011f2a4e13b4fd4c7c379-20261231
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=C+CX9lzrPD7XwaB+Mix3jUcsaI9tR7e5N6lUXLj8GKk=;
	b=KOjfjp67AOs82nUFUbu0EcZr1jfeRLA86rFEU3NFphiS9FPDzPmuPc7VQ4EU5WoU4sBXysNlJr5DoNjBxaqKh/KYr3u/V1Ajp+PRJVGDJ97HWeQ6jdZspB7AzUbyJQ04TFoxuePLruJrav8bFPsS2L9ziCVq5dggxIdNKgnSAzM=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:543ccf84-5b9b-4ab4-bac3-623939ce6223,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:be5d0929-3d5d-44d8-8341-7b56beda557a,B
	ulkID:nil,BulkQuantity:0,SF:81|82|83|102|160|836|865|888|898,TC:-5,Content
	:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:
	nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: e458e79c04f011f2a4e13b4fd4c7c379-20261231
Received: from mtkmbs09n1.mediatek.inc [(172.21.101.35)] by mailgw02.mediatek.com
	(envelope-from <meichia.chiu@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 551305359; Thu, 31 Dec 2026 01:05:07 -0700
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS09N1.mediatek.inc (172.21.101.35) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 31 Dec 2026 16:05:04 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Thu, 31 Dec 2026 16:05:04 +0800
From: MeiChia Chiu <MeiChia.Chiu@mediatek.com>
To: <devnull+achterin.gmail.com@kernel.org>
CC: <achterin@gmail.com>, <linux-mediatek@lists.infradead.org>,
	<linux-wireless@vger.kernel.org>, <lorenzo@kernel.org>, <nbd@nbd.name>,
	<petr.wozniak@gmail.com>, <ryder.lee@mediatek.com>, <sean.wang@mediatek.com>,
	<shayne.chen@mediatek.com>, <evelyn.tsai@mediatek.com>,
	<money.wang@mediatek.com>
Subject: Re: [PATCH mt76 0/3] wifi: mt76: fix the per-band LEDs of mt7996
Date: Thu, 31 Dec 2026 16:05:04 +0800
Message-ID: <20261231080504.1061191-1-MeiChia.Chiu@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261228-b4-mt7996-leds-v1-0-7d7a60b68ab3@gmail.com>
References: <20261228-b4-mt7996-leds-v1-0-7d7a60b68ab3@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_000515_020501_42099E4F 
X-CRM114-Status: GOOD (  11.67  )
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 28 Dec 2026 05:15:34 +0100, Christoph Krapp wrote:
> Since mt7996 uses a single wiphy for all bands, only the 2.4 GHz LED is
> registered, and it stays lit when 2.4 GHz is disabled while another band is
> up.

Hi Christoph,

Thank you for looking into this and for the detailed analysis and test
results in the cover letter. The issue you describe, where only the
2.4 GHz LED is registered and it stays lit after the band is stopped,
matches what we have seen on our side as well.

We are currently developing and validating a version for the per-band
LEDs of mt7996 internally. Once it has gone through our internal review,
we will post it to the list as soon as possible, and we would be happy
to have your review and testing on it then.

If you would like to try it before then, I can send you the patch
off-list in the meantime, so you can check whether it covers your use
case. Your feedback on it would be very welcome.

Thanks again for your work on this.

Best regards,
MeiChia

