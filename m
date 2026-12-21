Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B98E606A33B
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 12:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vo9yFJqA;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=E+PxYgSK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=H3G6xe/RoaItbPRrSt+sQq1XkcJB/s2lDpgoYcbUuRM=; b=Vo9yFJqAYM90dw
	VPxgsJRKbpvVNnDsgFmRgGwqh3sHKt+ehQvFO+ddiCtrnbxJavB1na3PukgsAgN2jyVDe+wmlw151
	1p7pgzjfMgbZK8C9IINKYLw269jKNxRhsAaoqAsvmuKnCHlYCQ5hxbPZnnOyLBWzx8RDn2KYmunDR
	p3X2rI3yEQjRFoagBZJrsY7ljcgHwraPJy1hvcRm3P/LWv6vwRydsOPrmisoU0V6ZdOrnc+AQo48X
	6p2n7Nmno2Ezt12b8g0wshVhtB7IWgvpOsU1igf9q5Kg6J6z9t8+8kXCnFsHHvm4ydQYngSWSpVL1
	YnRezZCmTIL2mULmKv0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc7i-00000007wB4-3q2I;
	Mon, 21 Dec 2026 12:04:14 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc7g-00000007wA1-11cg;
	Mon, 21 Dec 2026 12:04:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797854650;
	bh=L7DDMP4NLakaI3HhYrDNx9odBi23UhAXgl313kpTfuA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=E+PxYgSKP9rSd//lJ/+9i4gxvYEdtX2obKQ2spS6Nx3xBDVUMUk/DmnZnwxMTz6Ow
	 EV8kya59QgwE6dqIYx/5gtyecrkYNv1cDc9U0af+QUAI1S4ufbrO1Yh+anci3P2rVS
	 BoLXVnaautqcN8S8PD6MuhQubQHMzsJeGOVPxzKNCwRFIh3V1U+QwUVjaEyNLMa4X8
	 XwPJ5OWKx6Sxm9eop8CIhsugrlqqNr22w+cE8jV6bXRarmItekNl9ddtEdMvwZkB8x
	 caVYeUF3MgP8QS69u9ei3JUNnFKMeDQsLd3CZqcfbe5J037HGD+dOId2lGOOzrNz51
	 35ZWjaE9xqIsw==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 0AFD217E0EE1;
	Mon, 21 Dec 2026 13:04:10 +0100 (CET)
Message-ID: <613593a1-d38b-4f0e-9f38-c74dec81694a@collabora.com>
Date: Mon, 21 Dec 2026 13:04:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] memory: mtk-smi: add mt6797 SMI common support
To: rva333@protonmail.com, Yong Wu <yong.wu@mediatek.com>,
 Krzysztof Kozlowski <krzk@kernel.org>, Rob Herring <robh@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>
Cc: linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261202-6797-smi-v1-0-993ac3c36b8e@protonmail.com>
 <20261202-6797-smi-v1-3-993ac3c36b8e@protonmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261202-6797-smi-v1-3-993ac3c36b8e@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_040412_465704_81FDC7C3 
X-CRM114-Status: UNSURE (   5.50  )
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 19:11, Roman Vivchar via B4 Relay wrote:
> From: Roman Vivchar <rva333@protonmail.com>
> 
> Add platform data and initialization settings for the mt6797 SMI common.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>


