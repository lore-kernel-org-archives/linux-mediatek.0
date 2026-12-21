Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C27606A333
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 12:52:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JgDhrXlk;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=VpDv92BO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QK7XTkIZFkUdqalcUHfDr6bmrk5cxvOC/naEL0hBxto=; b=JgDhrXlka8oIm3
	HgAQKjnJIIrhUq183StF77H82h+bSh0zwcGYfSVdhcIWRfJaHENjqNUqIPg9DMhEvyFz462UndW2y
	eJdLPaLhR9cd4auLmti8gzQVkU+H4bihh3kljCmgVf9V5/XN1nhSOJvQ8V/wX+0sRfoy5ViBGX33Y
	76s4Zlzj4F/fqbMbyzKQcunJSKnL9PPpyUVK0ZI/27VKAVHE6hxhoa2kRFR8Tn6O3CrGkwJpm/H03
	OLt8spKVdV36TSVdRHSDBgjowCYq7eKf514l42m/YqqtpITIV5hitHk2600yfS9p3OXy8PayK54x2
	iScupNv/duQLHAsAdHBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcsG-000000081g3-3bmM;
	Mon, 21 Dec 2026 12:52:20 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcsD-000000081ep-33WM;
	Mon, 21 Dec 2026 12:52:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797857535;
	bh=+rVVz+cizpHp+IG4g8+Bksmd4VKW6GGdjWQlGtRZPFU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=VpDv92BOCbNc5zs8oKHo5rTDnyNaIPyp+xeuxVBgbU4BMwSjd58vUYkw5MnyM57CW
	 E9q6re+I/TqjeWc2K0V4j09+pWmznUM3iWEU3ujdagWh42AVhBF/6O7T5IXCh9xzci
	 LrW+UgtQwQhmMsr1lTk7xGy+TSH9wJUf6r0XUdOb/DZRLdnhf2JctI3MMAN3dZoZLj
	 NJZAUcUxW24DEhv+fEw0aHt73C2xZMZ3ycc8q0YeE80i5qljNjT8efJo1DCqMUA5Tu
	 7Pmb0ZDh8stBnQSZBY7mmn2zkhhe3b7BszZHpo9V07tGuDCtVqzOuax2aMvP8BH0+k
	 WLVqEO99Sab5A==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 162C317E0DBE;
	Mon, 21 Dec 2026 13:52:15 +0100 (CET)
Message-ID: <718d063d-9eb3-42f6-8a47-57b1a5d6f69c@collabora.com>
Date: Mon, 21 Dec 2026 13:52:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] dt-bindings: mmc: mtk-sd: add mt6572
To: Roman Vivchar <rva333@protonmail.com>
Cc: Chaotian Jing <chaotian.jing@mediatek.com>, Ulf Hansson
 <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 Wenbin Mei <wenbin.mei@mediatek.com>, linux-mmc@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
References: <20261215-6572-mmc-v1-1-70bebd084917@protonmail.com>
 <54d000a0-8d5b-4b79-8c67-3310b59767bc@collabora.com>
 <z8H_7NNeeshPlh2dI_gORI8dGCSOq3YlBWwlNF7VGMEfz1OWFFzUAP95USwKzye8xPK53kA1k8Z59cLuqEfgOP58v9s4m4jKshEc-reDUcY=@protonmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <z8H_7NNeeshPlh2dI_gORI8dGCSOq3YlBWwlNF7VGMEfz1OWFFzUAP95USwKzye8xPK53kA1k8Z59cLuqEfgOP58v9s4m4jKshEc-reDUcY=@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_045217_945568_C0B6DC7A 
X-CRM114-Status: GOOD (  14.51  )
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/26 13:04, Roman Vivchar wrote:
> Hi Angelo,
> 
> On Monday, December 21st, 2026 at 1:57 PM, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com> wrote:
> 
>> On 12/15/26 20:54, Roman Vivchar via B4 Relay wrote:
>>> From: Roman Vivchar <rva333@protonmail.com>
>>>
>>> Add compatible string for the mt6572 MMC that is compatible with the
>>> mt8135 IP, but doesn't have a source_cg clock input.
>>
>> I bet (and I'm 95% sure) that it does have one and that you did not find it yet :-)
> 
> I'm pretty sure it's correct and this SoC has no source_cg. Unlike
> newer SoCs, topckgen muxes are pure muxes without gate. I have checked
> a lot of downstream code, but I wasn't able to find any topckgen mux
> with gate bit.
> 
>> Please add it along with the other ones that have it as optional - you can thank
>> me later for that :-P
> 
> Do you mean add other SoCs in the same series instead of per-SoC patch?

No, I mean that there's a big section containing lots of SoCs down there, and
that has source_cg optional (as it has minItems: 2) - add it there.

Cheers,
Angelo


