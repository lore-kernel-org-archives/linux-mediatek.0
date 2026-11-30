Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7FCF606A320
	for <linux-mediatek@archiver.kernel.org>; Mon, 30 Nov 2026 08:25:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sFT8P+kv;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=c+1ddxjQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:CC:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rbV1hsUDZXcGGz9Xlee1Wv4IcdlE1oLLJnzmSOd9pX8=; b=sFT8P+kv5KdqPdPZJRKopUTUty
	n2OoV9gDziECNKucgU5kytLDwToFkM9baEATQsz/QwJMAptTFg2uVJ/zAfNO1hsRpu8KlAcAB7yyW
	2fVn+TZJXC0Z8/7NboWuxRZABq0DaKb+XLy53LZcmVmGDNU3SGm/jgAXkCLcD8AJPCUh6jaWTeAMB
	VzKrQWwRkktWAvpX+Cq3DHzcOyf8sa5whz7Syq0c2MtFRFbF04w7/HpGZSZRBMo8W3IFWeQtKlXro
	njraqMpIAM7sGmPntbqwgRiB1Xx7SffYGdQVtUOk/k+94l22CfPVe1rSd59Y92VvcuAgXfD8FDuVc
	ij4APOFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwhL-00000003jlo-2Bbv;
	Mon, 30 Nov 2026 08:25:19 +0000
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwhJ-00000003jl0-2HVJ
	for linux-mediatek@lists.infradead.org;
	Mon, 30 Nov 2026 08:25:18 +0000
X-UUID: 8f05d85cec9711f1a170bf5142e12a73-20261130
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:CC:To:From:Subject:Message-ID; bh=rbV1hsUDZXcGGz9Xlee1Wv4IcdlE1oLLJnzmSOd9pX8=;
	b=c+1ddxjQWgiI2+t1sCsf6SDQuufZyP6XbWNf6cU6/lBlx48LrTcRNVtUJwid/cqYBAzrojAP1pPeatIlrRWE9pBdV80pwZpGmDEleC5eB1sGNpN8i1Eob29p4Mkh+InclK9EvDmQq5VVF/jmVm5iGZeFudQrBOwFzXphwnezn1o=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.21,REQID:d796eb03-4c2f-459e-822c-883d155ea4c8,IP:0,U
	RL:0,TC:0,Content:2,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:2
X-CID-META: VersionHash:b0318ac,CLOUDID:1999401a-ae4c-4a2b-b1c4-72e411efd0c9,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|836|865|888|898,TC:-5,Content:
	4|15|50|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0
	,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 8f05d85cec9711f1a170bf5142e12a73-20261130
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw02.mediatek.com
	(envelope-from <peter.wang@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 286689826; Mon, 30 Nov 2026 01:25:10 -0700
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 16:25:08 +0800
Received: from [10.233.130.16] (10.233.130.16) by mtkmbs13n1.mediatek.inc
 (172.21.101.73) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Mon, 30 Nov 2026 16:25:08 +0800
Message-ID: <3e6e2ab4d7ab38528b4cf639dc05e4820d10d14e.camel@mediatek.com>
Subject: Re: [PATCH v2 2/3] scsi: ufs: mediatek: allow clock scaling when
 ufs_fde is absent
From: Peter Wang <peter.wang@mediatek.com>
To: Ilia Snezhkov <iasnezhkov@gmail.com>
CC: <martin.petersen@oracle.com>, <James.Bottomley@HansenPartnership.com>,
	<matthias.bgg@gmail.com>, <angelogioacchino.delregno@collabora.com>,
	<louisalexis.eyraud@collabora.com>, <linux-scsi@vger.kernel.org>,
	<linux-mediatek@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Date: Mon, 30 Nov 2026 16:25:08 +0800
In-Reply-To: <179578594781.39039.17064629203450675282@gmail.com>
References: <20261126031008.27506-1-iasnezhkov@gmail.com>
	 <20261126031008.27506-3-iasnezhkov@gmail.com>
	 <7b7d94ab4283b82aec13eae3f9c1d2e77873d88f.camel@mediatek.com>
	 <179574184161.52486.4990124402659702610@gmail.com>
	 <484a58e10c4bc9cde24ef731a4bd3051b9decac6.camel@mediatek.com>
	 <179578594781.39039.17064629203450675282@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.52.3-0ubuntu1.1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_002517_594039_6B3FE7A6 
X-CRM114-Status: GOOD (  13.23  )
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 2026-11-27 at 21:25 +0800, Ilia Snezhkov wrote:
> Should ufs_fde remain optional as ufs_mtk_is_clk_scale_ready() and
> clk_fde_scale indicate? If so, I will update Patch 2/3's commit
> message
> in v3 to describe the mainline 5e5976f5242d mismatch cleanly
> (dropping
> the misleading MT6789 example) and carry your Reviewed-by tags on
> Patches 1/3 and 3/3. Or if ufs_fde is intended to be mandatory
> whenever
> clock scaling is enabled, please let me know and I can adjust
> accordingly.
>=20
> Best regards,
> Ilia

Hi Ilia,

Thank you for your detailed explanation.

I checked different platforms, and FDE is indeed not a=20
required setting. However, these platforms set ufs_fde_max_clki
and ufs_fde_min_clki to the same value. This patch allows that
unnecessary setting to be removed.

As I said at the beginning, the logic is basically fine,
so update the commit message should be enough.

Thanks
Peter


