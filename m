Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40FC2606A332
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 12:04:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tNO/Tl1b;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=i/lLxugM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=A3ZZsL4Sg58B+cTN2TmVCaC+sk/UWfmJwSeBtUquTNQ=; b=tNO/Tl1baMFCno
	UgtrR0VQEgaLQXii1czoOm2f/Co+j9uogEYlnUS4Olr0mJZ+qx7/rkPoSi9MYIjL7Uy22dvbFDOug
	TxVzrPlUZW2kUhvFPuA+iPSwZiAeqHxAKpLMnLWhT+KRyV275a43pZbtg0R+CD3Zu5MP0kFvNw9Rm
	ozkoGQSIGsVlGVr0csYN87gI0sbfJhfn9iapSuMy+jtmqw+P8w3nW41BWEjgjhF9CG+wI9XpjqSyp
	FkQ2GS8q5U8nb+eoEp9aZjAxrFug9d0KRkH/h4QVHQxf+0L+fjvaXLMXMAR6zPhrewZjOoGB2mylf
	M259JU9/9F1FKWlFVzOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc7w-00000007wEQ-46nE;
	Mon, 21 Dec 2026 12:04:28 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc7h-00000007wA3-3xwE;
	Mon, 21 Dec 2026 12:04:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797854651;
	bh=0g3ahJKHmIFU0HvnH5Qn3Zv33fRW5J9QUlZdyLzcI1Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=i/lLxugMXOMnTK184ACKNReN7vpgNLVxV76BzKJKAO+o/jvyhB9tSgsH+FUTgtHqG
	 vzPRowRH9vz01/qwgGxe3U38FUKvHCIRMF3scqwsa83kPouBFNsKpKBnYEz/PT525H
	 jXM2BGc0T+K/gYcaSZT4zytiwIhev0rS4PUe4mrat+pYMSEJOoFGyKMqdCeBIJLSQa
	 k16jLz8BnpQiBZUjp+PSXQ3jPoeH9RPoZx+wzaY0q59xfkYUsEKzJKVXm4QU/oYydr
	 F661YS0x5NfN2kb8BGGNmfjW+Yyf2cP/YTVNmQ9575Iqz+CVB1uXNNdBtJyizoOi7s
	 cleRKVQA3MaWg==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 3E6C117E0F3F;
	Mon, 21 Dec 2026 13:04:11 +0100 (CET)
Message-ID: <43481919-016b-4794-989d-33595a94eab3@collabora.com>
Date: Mon, 21 Dec 2026 13:04:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] dt-bindings: memory-controllers: mediatek,smi-common:
 add mt6797
To: rva333@protonmail.com, Yong Wu <yong.wu@mediatek.com>,
 Krzysztof Kozlowski <krzk@kernel.org>, Rob Herring <robh@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>
Cc: linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261202-6797-smi-v1-0-993ac3c36b8e@protonmail.com>
 <20261202-6797-smi-v1-2-993ac3c36b8e@protonmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261202-6797-smi-v1-2-993ac3c36b8e@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_040414_159556_A21787E0 
X-CRM114-Status: GOOD (  13.45  )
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

On 12/2/26 19:11, Roman Vivchar via B4 Relay wrote:
> From: Roman Vivchar <rva333@protonmail.com>
> 
> Add compatible string for mt6797 SMI common.
> 
> While here, also wrap 'generation 2' list to 80 characters.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> ---
>   .../devicetree/bindings/memory-controllers/mediatek,smi-common.yaml  | 5 ++++-
>   1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/memory-controllers/mediatek,smi-common.yaml b/Documentation/devicetree/bindings/memory-controllers/mediatek,smi-common.yaml
> index 65931adcc6fc..a2544f5685fa 100644
> --- a/Documentation/devicetree/bindings/memory-controllers/mediatek,smi-common.yaml
> +++ b/Documentation/devicetree/bindings/memory-controllers/mediatek,smi-common.yaml
> @@ -16,7 +16,8 @@ description: |
>     MediaTek SMI have two generations of HW architecture, here is the list
>     which generation the SoCs use:
>     generation 1: mt2701 and mt7623.
> -  generation 2: mt2712, mt6779, mt8167, mt8173, mt8183, mt8186, mt8188, mt8189, mt8192 and mt8195.
> +  generation 2: mt2712, mt6779, mt6797, mt8167, mt8173, mt8183, mt8186, mt8188,
> +  mt8189, mt8192 and mt8195.

Minor nitpick here.

generation 2: xyz
               mt8189, mt8192 and mt8195

(in other words: indent it!)

Besides...

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>


