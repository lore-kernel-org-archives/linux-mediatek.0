Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 664AD606A33B
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 08:17:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OVAQrfQ5;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=L9EMPoDZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TZYexYrpSiMACB0N6SZEtjJyqCTUeYokIRRT85fUhwE=; b=OVAQrfQ5CH4+Ka
	qYrv1DbfhIgXozIadezsF3kuamrYLH5WF/CpS6aKKDZTmjzDOLtlmS0PFcMYmNvFI5RQTloyIKqJJ
	1EiywI25oUBcswWuBW35UzFgTX3dnjyXGd/gnnRIH1/qEy/RZ9Rqs1Jg7uc0jp3SJBcNfKxyzjj3c
	4lGqGsAR8VJBkavywJ6bRVu4Q4V/x4W5hw4EKLnCoSwEcXQap3gNRyCVjE4YlRt96ngcvMjppO1X/
	i5MqDwWKGjr3R4JQ1lQEg69mE6gbfOrFTN7Z5xd1VCEl8Q+vJNLte43Sdb5v201r0b9NPAVvzvyiA
	wHYHuoquXh0tQTFth29A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJ3P-00000006yaL-0iYZ;
	Tue, 01 Dec 2026 08:17:35 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJ3G-00000006yZ5-2pKT;
	Tue, 01 Dec 2026 08:17:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796113043;
	bh=3LjH/9Hge/uFY+GUCbNtv7h5XfkrH7nZJMaz7PdnJXQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=L9EMPoDZOivV16DIhUmdtsVog2pISjNU7czvvWjnxQh8FnUe9lvax1poeWGa21f3w
	 I/EP5sO+YR1t/eWxuxlABlo1BFoMyveRp0yEjm3Gbtr6MGndXfxqjXuR7mrqNguH+B
	 YCiV6055R0MvwJhUUPYR8x8c2NvlUE0QfCcjLUIhHERcMp5LUZVEnO/evDcF5+33qI
	 SODgwvatinVR0AUUTIx1Nane5drYg/D2a3CZOKbOt2w3ynHp+csoQERy8/UdaGSkxP
	 PZsoC12p+BCTbyaZPohGfdxShNiG5OQyu1sAi5fn+5nAUcwYQNDWqK9VmEBwsxL0xU
	 gRUMiY30KOugQ==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id C1EBA17E0883;
	Tue, 01 Dec 2026 09:17:22 +0100 (CET)
Message-ID: <75ad0788-985f-4405-883e-c56b280c8c50@collabora.com>
Date: Tue, 1 Dec 2026 09:17:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] dt-bindings: phy: mediatek,xsphy: Add support for MT8189
 SoC
To: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>,
 Chunfeng Yun <chunfeng.yun@mediatek.com>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>
Cc: kernel@collabora.com, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, linux-phy@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261201-mt8189-dt-bindings-xsphy-v1-1-e56506d0ab47@collabora.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261201-mt8189-dt-bindings-xsphy-v1-1-e56506d0ab47@collabora.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_001726_935576_0B2A4CEB 
X-CRM114-Status: UNSURE (   4.56  )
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

On 12/1/26 08:53, Louis-Alexis Eyraud wrote:
> Add compatible for XS-PHY IP found on MT8189 SoC
> 
> Signed-off-by: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>


