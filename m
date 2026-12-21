Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8A94606A689
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 11:39:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a9eYKqiP;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=L+vxvr6c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nP3C7jFStM9XX2M01JnMhsR1oXxwJLDo5kbiAsqJx0c=; b=a9eYKqiPawIvX1
	Vhk/OV/LAkNWl6TZVtXVHeHzerdv0FVZDHTgiTJnmd8ysPhA/yTBzBa1yumSdn8lWRcttYtjEJX1G
	hhBB8fxrcwaIQgDscOD4zfLr1wAGoPfFI3zyhnn9omrCj4ZmGXyCIErjE3RAeOIfok8O7nys64xTZ
	LoreHXR0yb0FY6AOYPg35SbRkIPliHILRCKjrN0I/0Wh6VP7ObB08Y9KzEbWh7vM+2zc0Ths/wELd
	cyYgtNeJGJ5Ay01nrdMaMNHL9bcGR8Rm3ewOfs3wE7Jq2ukEhxA0elsD+M+FFIoyuQjU9q/oQTWY3
	78ilx72k3HcHAoiZmwlQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfbjs-00000007r5l-1hZU;
	Mon, 21 Dec 2026 11:39:36 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfbjp-00000007r52-2nwf;
	Mon, 21 Dec 2026 11:39:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797853171;
	bh=OEO/1RDpdI5hVuVnKgTkcIie19H+EsLsZlQi4mGwTIs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=L+vxvr6cdGak2dRWc7SxduRs1qmB6f3l92jjNul3ddPLVfwIVdTVN18um1LjoWria
	 luARLhpXvsoKwXPKqiYFOPQA0X8WTF+49MYduR+HT9LSSeov7Z2u76fVuuq50Ty7EG
	 V6NycTYsHjakcwWTsZhddwLQSYsjofq8cttJoK/2gP4b+hkaBtAfMngG42TxuGBLck
	 bM6TSN+WG9QWRK95Baf4lEbfnonZf5xazzfOTXuwovkmdgyhj1ZqFib+wLh1nArorO
	 sclSgJvtqO9HsCbXT+oYcljY+oFELZmx6A/wZHyDZ75p1ydDQ/jNB9PpjzztVAqvnF
	 rtfoD+E3Wledg==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 5129217E034F;
	Mon, 21 Dec 2026 12:39:31 +0100 (CET)
Message-ID: <bb0fefec-3adb-4cb9-a67f-dd7a76387d97@collabora.com>
Date: Mon, 21 Dec 2026 12:39:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] pinctrl: mediatek: add mt6768 support
To: rva333@protonmail.com, Sean Wang <sean.wang@kernel.org>,
 Yassine Oudjana <y.oudjana@protonmail.com>, Linus Walleij
 <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 Andy Teng <andy.teng@mediatek.com>
Cc: linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
References: <20261216-6768-pinctrl-v1-0-aceb5f9fb2fa@protonmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261216-6768-pinctrl-v1-0-aceb5f9fb2fa@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_033934_057301_860DBE99 
X-CRM114-Status: UNSURE (   8.70  )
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

On 12/16/26 15:03, Roman Vivchar via B4 Relay wrote:
> This patch series adds support for the mt6768 pin controller. It was
> tested on a wide range of pins on Xiaomi Redmi Note 9 and Realme C3
> with no failures.
> 
> Based on next-20261215 tag.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>

Series is

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>


