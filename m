Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D74A606A680
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 09:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LtUpjOi7;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=HEKWArf4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:CC:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vDs6WQkNMeXmZoPqthuhkJU9Qr2sUNugqgmJ+OTP9EU=; b=LtUpjOi7ghnZ2Uq2JNxOPOp3GP
	yIumbJwfZhSZAUcKHx+4ZPJ3wtix/QcB1Lh+z7t7Dr1x0u7c/lgVe9GgIUIQGf1XzR7Ls5XQv/KJ7
	aXLH1if6YCpwfpTobNYEnA4wlpRXWy6G0SDuU+VLq4oYayneiyvxZVOE76lMCLvHWN0X6H6aX0cgN
	dbJUv5Ict5WKaWAXUlwAj2UXiwIky7KlXlvAjcBnL4jhkE3qhxHS+blgy2OK7NdC/bgb3lJCSkge9
	qZMTVe61m6r/hz4fpSf/Tmi4xhTH8mxynzWbhuvH5XeUg0lLdiUzlED0KmbQh/pn82RwaQrmMMN6R
	SCVgQjUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaV65-000000056fS-3SXQ;
	Mon, 07 Dec 2026 09:33:25 +0000
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaV63-000000056ee-24wb
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 09:33:24 +0000
X-UUID: 3c64c3f8f22111f1a170bf5142e12a73-20261207
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:CC:To:From:Subject:Message-ID; bh=vDs6WQkNMeXmZoPqthuhkJU9Qr2sUNugqgmJ+OTP9EU=;
	b=HEKWArf4bMMVxZtxy98FeaS56t1X1hRc85dp+uqEuclGIaPP+qyxPc3hWSB3AcIIF0gu+rxLx2dvO31SX/frcMyXQMROpZw9jNJcolPBrRPnhgLA8hwZL8WFWo9qyi1Dm1CmVUc+EIe5YVt3TJ4cmjiuGYB+iWZ8AlQmm80mTbQ=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:a351104f-9a33-428c-b5d1-1c6dea3877b9,IP:0,U
	RL:0,TC:0,Content:7,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:7
X-CID-META: VersionHash:d36851b,CLOUDID:950fdd29-0e8f-4b8d-9c7d-30d46365bfde,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|836|865|888|898,TC:-5,Content:
	4|15|50|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0
	,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 3c64c3f8f22111f1a170bf5142e12a73-20261207
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw02.mediatek.com
	(envelope-from <peter.wang@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 230599049; Mon, 07 Dec 2026 02:33:18 -0700
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 MTKMBS09N1.mediatek.inc (172.21.101.35) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 17:33:16 +0800
Received: from [10.233.130.16] (10.233.130.16) by mtkmbs13n1.mediatek.inc
 (172.21.101.73) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Mon, 7 Dec 2026 17:33:16 +0800
Message-ID: <9a68ec38cc12590eab7cc6fda82f907bc6180cba.camel@mediatek.com>
Subject: Re: [PATCH v4 3/3] scsi: ufs: mediatek: round scalable clock bounds
 to clk_round_rate()
From: Peter Wang <peter.wang@mediatek.com>
To: <iasnezhkov@gmail.com>, <martin.petersen@oracle.com>,
	<James.Bottomley@HansenPartnership.com>
CC: <chu.stanley@gmail.com>, <matthias.bgg@gmail.com>,
	<angelogioacchino.delregno@collabora.com>,
	<louisalexis.eyraud@collabora.com>, <linux-scsi@vger.kernel.org>,
	<linux-mediatek@lists.infradead.org>, <phone-devel@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
Date: Mon, 7 Dec 2026 17:33:16 +0800
In-Reply-To: <20261207060537.91526-4-iasnezhkov@gmail.com>
References: <20261207060537.91526-1-iasnezhkov@gmail.com>
	 <20261207060537.91526-4-iasnezhkov@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.52.3-0ubuntu1.1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_013323_552236_17AC3439 
X-CRM114-Status: GOOD (  11.65  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-12-07 at 06:05 +0000, Ilia Snezhkov via B4 Relay wrote:
> From: Ilia Snezhkov <iasnezhkov@gmail.com>
>=20
> ufshcd_devfreq_target() determines scale_up via an exact equality
> check
> against clki->max_freq after rounding the target frequency. When a DT
> freq-table-hz lists a nominal value that a PLL-derived clock cannot
> hit
> exactly (for example, msdcpll_d2 on MT6789 delivers 191999939 Hz for
> a
> 192000000 Hz DT maximum), clk_round_rate() produces a rate that never
> equals clki->max_freq, so devfreq scales down once and can never
> scale
> back up.
>=20
> Round clki->max_freq and clki->min_freq to a fixed point of
> clk_round_rate() in ufs_mtk_init_clocks() for ufs_sel (and ufs_fde
> when
> present) before ufshcd_devfreq_init() builds the OPP table from those
> bounds. Iterating up to four times verifies that the subsequent
> clk_round_rate() call in ufshcd_devfreq_target() reproduces the
> stored
> bound rather than rounding down again. Skip the adjustment when
> hba->use_pm_opp is set (where devfreq uses the OPP table directly and
> ufshcd_clkscale_enable_store() passes clki->max_freq to
> ufshcd_opp_set_rate()), or when rounding fails, does not converge,
> overflows u32, or collapses min >=3D max. Update clki->curr_freq once
> from
> the pre-rounding bounds so max_rounded =3D=3D orig_min cannot overwrite
> it
> with min_rounded.
>=20
> Fixes: b7dbc686f60b ("scsi: ufs: ufs-mediatek: Support clk-scaling to
> optimize power consumption")
> Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
> ---

Reviewed-by: Peter Wang <peter.wang@mediatek.com>


