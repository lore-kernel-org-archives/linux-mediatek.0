Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB16606A33E
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 17:50:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VWu5RwLH;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=CsdjUxqR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2KCNG+FxE5CBzD/4nxh0OYWj6Vuz8qcGJq9sS96arRo=; b=VWu5RwLHQ/oZwN
	pbVXZ7p6z2Nk4dE0WBbeKNN3zmvmvuVpmG7MIH0ZplzHZENe00lOZXY4iFVV9bDulhHhIhRp4bR2d
	TwQTwI/eRFMPqH//08zN5CGjz5VKcJ3z5GczRR+UK8mV3tfJR8jgtwE7fnI37N3HBilePBlJmbLMK
	0Op8kbo3ylCMYSmR3i4u4h3Vwqq93uUOiOw+BKrDthzn5JyAv3UE/6OH4oTCHIwntFP6+7gKQsL6e
	8gZG/4o/f+UQt+/SN+6fLgoUL+SVcuyFgDdT5sPIaxY8qmFWuhHxEa63BdYlwUi5qUT5COWuecysB
	Li/Cvp0Ic2ODUlp8VIuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4ks-00000001YIe-1EKZ;
	Fri, 11 Dec 2026 17:50:02 +0000
Received: from 011.lax.mailroute.net ([199.89.1.14])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4kq-00000001YHF-0jgK;
	Fri, 11 Dec 2026 17:50:01 +0000
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmHCW6Dx4z1XMYJL;
	Fri, 11 Dec 2026 17:49:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797011393; x=1799603394; bh=2KCNG+FxE5CBzD/4nxh0OYWj
	6Vuz8qcGJq9sS96arRo=; b=CsdjUxqRj73D/SI1TX8f4nU1QfF6HfLXqUea58we
	tTUE/7aStB5uNCg/yBhf7wVL7j5zFj5F2snX2dIeSEnV7n+gNL3XLRhVhSO0eSkh
	BcK5KHMv9fWOWIz7dPxhElVPIUhafoqnss44vvyF4B1Cqklpdf7VvyZStRex4JoG
	pV18GZtyNL4d7fx0dnpelZ2n3unsWcPuKfEvJexNk3w+V8+MFCPeJ3ir0y3pNEkq
	9OXf1Kdunlpwoh78TSs2Kzkq5+55YI8gbuuu4rO1xA/dT254Zd1MUhfoFmzgSLki
	bw+333Hw3aQ4AaGJnwEA/aoUYMVoZqhfJfOfhpwpBjopZQ==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 9WRfhx8mGSFo; Fri, 11 Dec 2026 17:49:53 +0000 (UTC)
Received: from [IPV6:2a00:79e0:2ed2:d:84ef:7533:5981:7d5] (unknown [104.135.182.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmHCN11vkz1XM30h;
	Fri, 11 Dec 2026 17:49:52 +0000 (UTC)
Message-ID: <461adf66-5f3e-492b-99c7-2c741e44127b@acm.org>
Date: Fri, 11 Dec 2026 09:49:51 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v13 09/15] ufs: dwc: Move shared M-PHY CR bitfield macros
 to ufshcd-dwc.h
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
 <20261211-b4-ufs-s32n7-v13-9-9c196a0a00a8@oss.nxp.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261211-b4-ufs-s32n7-v13-9-9c196a0a00a8@oss.nxp.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_095000_228129_F9E7BE4C 
X-CRM114-Status: UNSURE (   8.42  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 1:41 AM, Larisa Grigore wrote:
> The bitfields of the FAST_FLAGS, FW_CALIB_CCFG, RX_OVRD_IN_1 and
> RX_PCS_OUT M-PHY registers are defined in the AMD Versal2 driver, while
> the register offsets themselves are already in ufshcd-dwc.h.
> 
> Move the bitfield macros next to the register offsets so other DWC based
> drivers can program these registers without using raw values.
> 
> No functional change.
Reviewed-by: Bart Van Assche <bvanassche@acm.org>

