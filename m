Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FE9D606A335
	for <linux-mediatek@archiver.kernel.org>; Thu,  3 Dec 2026 14:01:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XUX+7mRf;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ajC06Mby
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aFu0UmYQXUJe2HFrol27ke31atGCVCSLivACaiSCf3w=; b=XUX+7mRfiHdzII
	T6gSlYNnHwWvDSBjIxS5Y9mhn4ZIZUdEiW3s3T+aX1J8PWmR9VGK0yF3lOY+PBeD5zk1/4Glb9XrB
	WHPz3qUK3yXioWuF+IIo+dP2DqsCdIWrHZ9X8OgSkqZ10FlRqT/AhTNC6JANYVBrkyGTv6EIYXMq+
	7PpjQlKYhbgjloqIjYvXwbzITYf4pfp8Pis1Rx6/MltOz/ZTWRtxH5HNv5vkat6qwPy3KMmNelEi+
	06W2Kouf0tvmcbc4yTTZpcDtEC+/IhGx3N9nnYBo2qxG/R2U/zso6IHr9wWL0OLZUdIDcENidaHkL
	W13YAtbJy85be5fkiigw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7NF-0000000Er2q-1947;
	Thu, 03 Dec 2026 14:01:25 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7NC-0000000Er2A-2o3b;
	Thu, 03 Dec 2026 14:01:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796306480;
	bh=DLaCEPihY7bZfgAHZNGK+0YZPT3/JEySQovA7wEuwmg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ajC06MbyRDBGCKHF1jErJVEG6xem7001j6EnHlp/JZTtyqEEPMadiati1dur2AXp0
	 +KW5sDVQ7gbhX1UqsHDprG6KL94r3Gegrrw8HibCuyGs0o/RFtiY4afboZsid0VK55
	 h0r3sxwK4vGzMxBynYapFPv/tuIuEs6ebhtlFDca5BvETeTTE3kllrtcT0zfacv774
	 TGN09j9GqYCzmWpenYGVNcT7Tl17iusbZwWHiA4eo4bywDFz3PI/Mz4lSVJTSOugfm
	 xkt6a/jsl9XNu0PFGTVDEQZzxKkHfGz+HYzcgnWxI76URA/mkF25MFFpbyIm2J0Jah
	 K1ljBcPCzwWmg==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 0393217E0192;
	Thu, 03 Dec 2026 15:01:19 +0100 (CET)
Message-ID: <17e4b779-e447-4e99-b7a2-2f7ba63efa4d@collabora.com>
Date: Thu, 3 Dec 2026 15:01:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] pinctrl: mediatek: support PCIe on MT8196 pins
 169-171
To: Arnaud Ferraris <arnaud.ferraris@collabora.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Matthias Brugger
 <matthias.bgg@gmail.com>, Sean Wang <sean.wang@kernel.org>,
 Linus Walleij <linusw@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 linux-gpio@vger.kernel.org
References: <20261203-mt8196-pcie-pinctrl-v1-0-3ad964dca8a3@collabora.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261203-mt8196-pcie-pinctrl-v1-0-3ad964dca8a3@collabora.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_060122_888830_32FB7F37 
X-CRM114-Status: UNSURE (   6.71  )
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

On 12/3/26 14:05, Arnaud Ferraris wrote:
> Pins 169 to 171 can be used for PCIe port 0 when selecting alternate
> mode 6, support this configuration as used on the Genio Pro 5100 EVK.
> 
> Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>


