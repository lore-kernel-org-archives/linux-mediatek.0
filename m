Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11AC4606A31A
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 11:16:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eRu9BC0B;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=AB2ALqFJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XWDB1x+ZXsGZw59M9OAVfrBMzb9RWxPfq6NfWnhzCTY=; b=eRu9BC0Bbn+DVq
	CkQm8FWKGyfyTbrAf/OIOd01onSo7FYh4FAOrwnJTR4oMSzuXH0Oms9EqKzCDLUiTTl04lbRQHfrV
	DIBBZZEI2fIOWcvY/xmYP5f+1+CQSUTkCa7exrzngfgz14fIbUs2mEO2uq0Ap6oXMLxOxVWRpLtbc
	VBEOt9ThNFId88mEvBgD0E/34Z1NwbDLzoI5f0MK/4MQwiOLson1rkjV+IvvePKXXrtg2ks/3w5qU
	iqxbk+uCPROL6LRCQ4h2ls7e3oyi9ste21e3YqzeE/u/dgIXao037/IE+QzMOYWlAn2tGAkoFdCXr
	UpSA3hIjfImHsR+ox6Yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfbN3-00000007oKw-3LVS;
	Mon, 21 Dec 2026 11:16:01 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfbMz-00000007oK7-3Nz3;
	Mon, 21 Dec 2026 11:15:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797851755;
	bh=0Sm6Fqz0jv3RTM6kdH5v/gDSB1ojy7S2pbZYjZtVWqE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=AB2ALqFJpPnqifzUU6N7ku3YPcoCnFNgNOQTsp6WtLCGqS/Stw/jFkjo3KCrR7Q9r
	 DVT3hDVnPbVRp7f16Px3oxDB5xo76qvUaFMoCgKwjxsTuyrnwAea/VJHBGsenRp6jS
	 RMmvMmwn+dERhJYoVbXC+gm6pBjCCUSk9MH3EJ4pOByDbSm7oADahTuO70nFck9fSf
	 3GsV8LN07zA/V0J6ROS6n9+mqEnsmxOMHz94gxUF+tzZeEAzJnDRwI/RjKPtPTYh0S
	 XQFSXLA3691659PeefbD7efSJDkj+xDKNhyLyofAYnbkHXU98DWDdut5ZW7trGrVNP
	 h+QWX5OW2cnPQ==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 4325617E0311;
	Mon, 21 Dec 2026 12:15:55 +0100 (CET)
Message-ID: <bac3374e-e05f-4377-b957-ca425a739d82@collabora.com>
Date: Mon, 21 Dec 2026 12:15:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ARM: mediatek: check ioremap() return value before
 writel()
To: David Maximiliano Hermitte <davemadmaxxx@gmail.com>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 Russell King <linux@armlinux.org.uk>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org
References: <20261220153805.26011-1-davemadmaxxx@gmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261220153805.26011-1-davemadmaxxx@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_031558_034261_94B8A845 
X-CRM114-Status: GOOD (  14.15  )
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/20/26 16:38, David Maximiliano Hermitte wrote:
> In mediatek_timer_init(), if ioremap() fails and returns NULL,
> writel(GPT_ENABLE, gpt_base) dereferences a NULL pointer.
> 
> Warn and skip enabling GPT6 if ioremap() fails.

How can that actually *really* happen?

Cheers,
Angelo

> 
> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
> ---
>   arch/arm/mach-mediatek/mediatek.c | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/arch/arm/mach-mediatek/mediatek.c b/arch/arm/mach-mediatek/mediatek.c
> index fd3a8834f..b3d22eb3b 100644
> --- a/arch/arm/mach-mediatek/mediatek.c
> +++ b/arch/arm/mach-mediatek/mediatek.c
> @@ -26,12 +26,15 @@ static void __init mediatek_timer_init(void)
>   	    of_machine_is_compatible("mediatek,mt8127")) {
>   		/* turn on GPT6 which ungates arch timer clocks */
>   		gpt_base = ioremap(GPT6_CON_MT65xx, 0x04);
> +		if (WARN_ON(!gpt_base))
> +			goto out;
>   
>   		/* enable clock and set to free-run */
>   		writel(GPT_ENABLE, gpt_base);
>   		iounmap(gpt_base);
>   	}
>   
> +out:
>   	of_clk_init(NULL);
>   	timer_probe();
>   };

