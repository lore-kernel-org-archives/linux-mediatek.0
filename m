Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0491B606A68E
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 17:51:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fAuPYUoi;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=kMBRQFKO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iqNb2j/c9qKZXrc0HoCeGXiQEXK10B2wWy9XeEiq+H8=; b=fAuPYUoiuRc3uF
	mgaGXzf46VaTZrGlp+ydlInvzE6SgHJwC/mq++5QsNpm0v0Sii3VnHxTRa8m0r6mbiujUPYLfywqv
	PdF/OMN5XG2Qjqbdu6OYrzr/pBlBUTSoSyLKJaNfXzf0J+r3wXrwuy5Y+m/Teh4+ow+PClM7T9s6r
	AP3M+3rCBAD48lFAWmUPKzQbMBLYEMSpYsO4mwJCtc/pA2qIOYDITL4yFxo7vRkVI2hYEKZK82cFq
	ovOHdAdVKLMwd9dXEbR7lIp6QXDYi2UbtuNXkLk3UWzpdDFAxagdgmasIl7Y2vN6kF3ZY19Fgv5fn
	K77l7Nyl02dEnUpI9mHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4lu-00000001Yc7-38l1;
	Fri, 11 Dec 2026 17:51:06 +0000
Received: from 013.lax.mailroute.net ([199.89.1.16])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4ls-00000001YbT-2WWV;
	Fri, 11 Dec 2026 17:51:05 +0000
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jmHDm2FBrzlkvPb;
	Fri, 11 Dec 2026 17:51:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797011458; x=1799603459; bh=iqNb2j/c9qKZXrc0HoCeGXiQ
	EXK10B2wWy9XeEiq+H8=; b=kMBRQFKOeX0Q9qoDgZHFzIVZ+237avNhlbjWulBA
	8eH4udBz5/+wz01SBh8KMQsJ0MtYa+hc31AzWLe5gwbkMdWRP1WB/Agb4HHXPPUz
	4Ns9uEDf9ejs4GeyQYl105ePBrmfHvdTUmKH2I/H6UYPFfwobxzeeaJIGlkKQ1pD
	ePmx+2ECPIO+XRs1EjvR4rC7nnOMEQuUFlCjcPJ9pPZnQ66dUufWaTks2Jwb8VlH
	FNEhAQCLDLUKkEgQ5ITPtbMfQQb8e2QhRbkJ8CdVgZzMw8NPB5KZ7Da7LLphWjis
	t+7mZAMs6Cpi87QQ7jhyFSy11FZuGbEqQFoPSu5+ZvxpKg==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id EoOTfaZjysoG; Fri, 11 Dec 2026 17:50:58 +0000 (UTC)
Received: from [IPV6:2a00:79e0:2ed2:d:84ef:7533:5981:7d5] (unknown [104.135.182.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jmHDc4QYSzlfvpK;
	Fri, 11 Dec 2026 17:50:56 +0000 (UTC)
Message-ID: <2533790b-ad35-47b6-b245-d51da0e02269@acm.org>
Date: Fri, 11 Dec 2026 09:50:55 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v13 06/15] ufs: dwc: Move Versal2 M-PHY CREG access
 helpers into ufshcd-dwc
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
 imx@lists.linux.dev, devicetree@vger.kernel.org, eballetb@redhat.com,
 Frank Li <Frank.Li@nxp.com>
References: <20261211-b4-ufs-s32n7-v13-0-9c196a0a00a8@oss.nxp.com>
 <20261211-b4-ufs-s32n7-v13-6-9c196a0a00a8@oss.nxp.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261211-b4-ufs-s32n7-v13-6-9c196a0a00a8@oss.nxp.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_095104_652986_167606D5 
X-CRM114-Status: UNSURE (   7.02  )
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 1:41 AM, Larisa Grigore wrote:
> The AMD Versal Gen 2 UFS platform driver carries local helpers to access
> M-PHY control registers through the UniPro CREG interface.
ufshcd_dwc_dme_set_attrs() and ufshcd_dme_get() return a positive UIC
result code on DME command failure. Before exporting these two helpers
for broader reuse, please normalize positive return values to -EIO (just
like patch 2 does for ufshcd_dwc_link_is_up() and patch 5 does for
ufshcd_get_tx_fsm_state()) and update the Return: kernel-doc lines
accordingly.

Thanks,

Bart.

