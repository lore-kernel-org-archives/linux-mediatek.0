Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E7EA606A33F
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 17:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IYb2JR/m;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=CR/4yb1m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=p5KgFK+dqXGmW0ePaflKcr6kuoEGpPmFdNDA/Ffubso=; b=IYb2JR/mKcpy7h
	0VwxFtlIpyscPD44VsLuoFKb444RxB3uKPMhlHF4ugrDwU6tFkkmSamIcxiuuzQ1aXprjR8BF1BxS
	C9U5netL85XSL3ovLBmQTrFaM2W+H+TkCCwWFvA1McMco9/keSm5D2VamD9HUF6RsWb2Z4U9wn1ha
	/+kW0XsiyCby0Ke/jdF7w9R07BH5GrnSThJozkWEH+EZ4j88beScuDwr3FXilb3o9TUcWNSM7u1SM
	UkEf0hB1t6/bvZvEXYk0W5Tl7vZcvAQYVNNnc/0mn2JzH3s7GB4rQh9z9txAEAsFaczPicfy6HEKN
	4yOhNX5fOFoKSSQREQpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4k1-00000001Xl2-14IY;
	Fri, 11 Dec 2026 17:49:09 +0000
Received: from 011.lax.mailroute.net ([199.89.1.14])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4jx-00000001Xie-02EV;
	Fri, 11 Dec 2026 17:49:07 +0000
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmHBR6YkRz1XM0nl;
	Fri, 11 Dec 2026 17:49:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797011335; x=1799603336; bh=p5KgFK+dqXGmW0ePaflKcr6k
	uoEGpPmFdNDA/Ffubso=; b=CR/4yb1mbh+KcbvlNHRQRXxUOlxeBPKMsxnmyfVm
	XbFWU8HIWODbtDIG1rBMMCDY1p1c46ZPt/T5vrjCVhyyBedRv77ltqdXFgCZ4Ve4
	z1s3S2bZAV5BWgkM7L1v6A9PVpVvJad6MnsDBnLufw2sJwt25jc2K66ku3vTtleP
	VM5O1gSk0qep+6+kSVAx05Z/n9cDXbmmVBIj6ry+t5FP4bpqO4u/P8Bd0d40KiKh
	XfY+4Tf6A7ccYKaKBSdf3rJm+CufyecRjq5tOArR2q1pdnDEUkoQhT68/Vt+4BVC
	a0XPAOtyy1fZFNRlMdNYDkrGiFpejVm85cmX/ltPbMdhBg==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id t7l2b_rflKTg; Fri, 11 Dec 2026 17:48:55 +0000 (UTC)
Received: from [IPV6:2a00:79e0:2ed2:d:84ef:7533:5981:7d5] (unknown [104.135.182.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmHBF74Xjz1XM30h;
	Fri, 11 Dec 2026 17:48:53 +0000 (UTC)
Message-ID: <e7001140-604f-42e0-91e0-2fd6ee2b06ef@acm.org>
Date: Fri, 11 Dec 2026 09:48:53 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v13 05/15] ufs: core: Add common Hibern8 TX FSM polling
 helper
To: Larisa Grigore <larisa.grigore@oss.nxp.com>,
 Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>,
 Stanley Jhu <stanleyjhu@google.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Asutosh Das <quic_asutoshd@quicinc.com>, Can Guo <quic_cang@quicinc.com>,
 Pedro Sousa <pedrom.sousa@synopsys.com>,
 Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>,
 Ajay Neeli <ajay.neeli@amd.com>, Manivannan Sadhasivam <mani@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Krzysztof Kozlowski <krzk@kernel.org>, Peter Wang <peter.wang@mediatek.com>,
 Chaotian Jing <chaotian.jing@mediatek.com>,
 Stanley Jhu <chu.stanley@gmail.com>,
 Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
 Heiko Stuebner <heiko@sntech.de>, Orson Zhai <orsonzhai@gmail.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Chunyan Zhang <zhang.lyra@gmail.com>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 NXP S32 Linux Team <s32@nxp.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-samsung-soc@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 linux-renesas-soc@vger.kernel.org, linux-rockchip@lists.infradead.org,
 imx@lists.linux.dev, devicetree@vger.kernel.org, eballetb@redhat.com
References: <20261211-b4-ufs-s32n7-v13-0-9c196a0a00a8@oss.nxp.com>
 <20261211-b4-ufs-s32n7-v13-5-9c196a0a00a8@oss.nxp.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261211-b4-ufs-s32n7-v13-5-9c196a0a00a8@oss.nxp.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_094905_061539_F6334A83 
X-CRM114-Status: GOOD (  13.74  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 1:41 AM, Larisa Grigore wrote:
> Factor out the common logic used to poll TX_FSM_STATE until the TX lanes
> enter Hibern8 into ufshcd_dme_check_tx_hibern8().
> 
> The HiSilicon and Qualcomm drivers currently implement similar checks
> using the M-PHY TX_FSM_STATE attribute after PHY bring-up. Move this logic
> to a common helper in ufshcd so it can be shared across host controller
> drivers.
> 
> Switch the HiSilicon and Qualcomm drivers to use the new helper and drop
> their local implementations. While at it, normalize the "TX lane failed to
> reach Hibern8" error path to return -ETIMEDOUT instead of the raw
> TX_FSM_STATE value (qcom) or -1 (hisi), so all callers get a proper errno.
> A failed TX_FSM_STATE read that completes with a positive UIC result code
> is reported as -EIO. This is an intentional, harmless change of the
> returned error value; the pass/fail behaviour at the call sites is
> unchanged.
> 
> This also prepares for reusing the same M-PHY specific Hibern8 check in
> a subsequent commit.
Reviewed-by: Bart Van Assche <bvanassche@acm.org>

