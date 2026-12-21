Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E823F606A338
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 13:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N1eIsEAT;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=WJsog6CC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1m93+uTQeK3EdByMhqJ0bQdj9F/0s28/pIJ0VzUhdfA=; b=N1eIsEATVnGE48
	wrz9LMfEAmjfAB4/WnaIXO4N50H8ahHn6I0QwghnG45qnp4G5iAzJQCh1417ZSKNgQxsDy466o89D
	6TVOOzXNJQZRZ5Zc+67vghWRkvXU1yCHoKQi5faDxXTwyzR+U/+3rnlKqzzSIaKOzqeGK4SJcFdhy
	9HHurYd8yH8QilFRD7ghlVRioRIHFpgstVL6LrB35aldUE9Qji4dcECFb4mQtA8T7ZKledkO3E7BU
	o4kNuaNXreK5hwhyZj35Ua7/5JqPn0p9xHjmRuOJ4EpK3darrT92d0/UAQLQ0qzeDGDkhcROTjAy4
	sGYXY1f2dbBgiGv8JfxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfd0B-000000082Yl-19qR;
	Mon, 21 Dec 2026 13:00:31 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfd08-000000082Y1-1rzY;
	Mon, 21 Dec 2026 13:00:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797858026;
	bh=HOy1nylq6l3VnwswuEFA4Blq0fRC4t/gnCp37ypaJkg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=WJsog6CCaZmV8zL2Gm4KwDX8zeEdeBte4UEDfsnvZBmTrGxlhWJrSHnwqwB0pcbdE
	 8VRhS6Zo3sWWlADPeUeukxPFUQguXF5T9iKTqSPoKa+R8f/GqLpqxwpk32eyCN8UWC
	 PJO9HePBAlXk18sjKkrHN2YqygXQm7WwvUclvZmKEbs+GZjv05Nj7Z7lw21NXpY+VE
	 akmtjhseidJmOEbHn5cFQNBFkLEcfp3x3qSB2b9FCsJr2pkHuZ3LoWVcZo+5DiszrY
	 l4OYqsA558VwOJZQdIIIx0SX4b41hptUCjsdk4v2V7d+zF5JrJpYBBB301rA5wximL
	 ZCuBKtP9Wpnbw==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id BB5DF17E0EE1;
	Mon, 21 Dec 2026 14:00:25 +0100 (CET)
Message-ID: <138f65b1-e9b7-43a3-9299-741103b76d07@collabora.com>
Date: Mon, 21 Dec 2026 14:00:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/5] thermal/drivers/mediatek: Add support for setting
 sampling mode per SoC
To: bengris32@protonmail.ch, "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Matthias Brugger
 <matthias.bgg@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>,
 Henry Yen <henry.yen@mediatek.com>
Cc: Roman Vivchar <rva333@protonmail.com>, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org
References: <20261221-mt6797-thermal-support-v2-0-3ba853f2f264@protonmail.ch>
 <20261221-mt6797-thermal-support-v2-3-3ba853f2f264@protonmail.ch>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261221-mt6797-thermal-support-v2-3-3ba853f2f264@protonmail.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_050028_667350_2876E4A3 
X-CRM114-Status: UNSURE (   9.81  )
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/26 13:13, Ben Grisdale via B4 Relay wrote:
> From: Ben Grisdale <bengris32@protonmail.ch>
> 
> The auxadc thermal controllers on MediaTek SoCs support hardware
> sampling, controlled via the TEMP_MSRCTL0 register.
> 
> The sensors on some SoCs may suffer from a certain amount of
> jitter between readings. To mitigate this, especially on mobile
> SoCs, MediaTek usually enables this sampling functionality [1].
> 
> Add a new member msr_sample to the compatible data for configuring
> this on a per-SoC basis. No functional change intended for existing
> SoCs as the default remains 0.
> 
> Link: https://github.com/helio-x20/linux/blob/helio-x20/drivers/misc/mediatek/thermal/mt6797/src/mtk_tc.c#L898 [1]
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

