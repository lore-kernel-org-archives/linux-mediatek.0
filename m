Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72283606A327
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 09:55:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PeMQOx37;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=DntherFy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=s9+AvOrWs6wfykf9mcZbcfpr2QBV9Zg0NZuF63V0iwg=; b=PeMQOx370+BNKC
	HyagfasVIM24kQcEiLj9o7IKK7rhstIsSqcK31HwqKaw83LdUeGC4tzy3KMQ0k6B5KN/uaJtYkyIt
	qmsMwrGuDueyMjnQXybJ408a+irCs/3/yfiCNrAvlQ7YeBP4KL7BV4q+39sI3Y6H3H3M4dO7zOxAo
	ltTASH1sz0Tfvfgdnpf4kspm4MntBgLK4EI3zUNCz0yuARGkkztZ7+TN5tBN9bkUdZFlP3t27qlin
	axM56fhP5qq5Iro1z5QGPzRakMkj5szTF57eGJvoCJ0orex0AHYof6v5cc7aeqkx68uX7Wpk/jAM+
	hlm5Gy4KUiCjQML3bt0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKZh-00000007H9s-3qpI;
	Tue, 01 Dec 2026 09:55:01 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKZd-00000007H84-1V2Y;
	Tue, 01 Dec 2026 09:54:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796118895;
	bh=qa77p/ZsLFKnxVYNgGVFipP3cMmdYcwG8aGbSgMQPNw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=DntherFyokCfreuNybyuJ29wiB19kxCmNMJx/Stc9pTFFj2yFajdfbokejtqLONvZ
	 7F+wAyYBsxs77woxftWdQmtkS9ICiZfu8nnT5tE3mxQiHa0QG85gjQskDj0ridRnca
	 0PtcRhNo5//JXEnai35EUG7H5E7X4PaFb1zG9sTNT1YKa6kv+wtjwZTTydorFHasKd
	 VnBKiv+HWzgBca+xhC7WaRi5+pqYrWLAYy38LhtiMvymvQWKM2atqUTeSuUWKEv2QI
	 xxQuIumh/pYwe6W9e0pTSAb/iJKWqme2jTgPjZjNuFBrttXySEdrchkJo+L1pbPu2L
	 k5yqsQfkQO3JA==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 5FB1117E03C7;
	Tue, 01 Dec 2026 10:54:54 +0100 (CET)
Message-ID: <06979e95-93a6-41a9-b1e7-019fdb01d721@collabora.com>
Date: Tue, 1 Dec 2026 10:54:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] spi: dt-bindings: mediatek,spi-mt65xx: Add compatible
 for MT6789
To: iasnezhkov@gmail.com, broonie@kernel.org, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org
Cc: matthias.bgg@gmail.com, leilk.liu@mediatek.com, me@adomerle.pw,
 Roman Vivchar <rva333@protonmail.com>, devicetree@vger.kernel.org,
 linux-spi@vger.kernel.org, linux-mediatek@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261127030542.11696-1-iasnezhkov@gmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261127030542.11696-1-iasnezhkov@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_015457_589252_E26293AC 
X-CRM114-Status: UNSURE (   6.48  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/26 04:05, Ilia Snezhkov via B4 Relay wrote:
> From: Arseniy Velikanov <me@adomerle.pw>
> 
> Add the SPI controller compatible for the MediaTek MT6789 SoC using
> mediatek,mt6893-spi as its fallback compatible, as MT6789 SPI is
> programming-model compatible with MT6893 and needs no driver change.
> 
> Signed-off-by: Arseniy Velikanov <me@adomerle.pw>
> Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>



