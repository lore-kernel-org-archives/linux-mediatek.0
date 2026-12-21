Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F8F6606A333
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 13:01:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lluDjd7Z;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=I4IUpvNa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BWIfVyevaUPtegndWnMkDemhm9OfcCDM4S5ST1FAHXE=; b=lluDjd7ZRBL1LX
	B/VOUPJiCgU3yDToXm7k+qW/6pqYqipYdnNBFTzi3G2NrJh/w8pCTn3oBTh3HRStODG4QcbU8IlfJ
	SCo1Z0wtuqa9gpQQuT/9kl5ZM/5g5yXGFnTel1MxdTK1Koytvm2+5/l8RNCsCPq1Ot5UILyagSfMg
	8ZO7P5CsjlJhMQTFWCw5nMjgOKP4JiLrpFgTZlOiqB00kw4CWDKwVE3Udbgr4NgT8VViaCUGLsXFI
	TGf9bVKHqmaWotV95dV8nL3bZWN5GT2PHSexPvSKS6CIikOUX0YG0tPHJINZE3in/xcEm5vE8tiCg
	77LBM4XkYo18g+DuQWgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfd0v-000000082q4-0BUL;
	Mon, 21 Dec 2026 13:01:17 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfd0q-000000082od-2kqG;
	Mon, 21 Dec 2026 13:01:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797858070;
	bh=KWRJma+d3PfeZ2Ybn+UflqLfHv5MmO5YhsSwbat8mtg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=I4IUpvNawWb1a2STo1XP8qaYhg8AAQe319d3WtyYfBL615dmRQGvCheOSB+acfacs
	 PNBaW5hPIOk0BaxrYkCGFe2H7NYDaAhgJXCotLlkvV3SfDFbObkEkzUpzz8ulrRBcN
	 A8WnONC87sYUJnZuG/9s1LeZTVyKyQ75Csr2+55oDmTyheVhddkW3gez5Q3Byz4PHe
	 GsMjqJn6uQ1jTVntYuuOHJENEAqU+Kax1k/u11ekdd7FGBOjJwK8IPq/+4UXIrwcqb
	 o24/X9vlxryiJq/EKNpv22jJX5h97iTPyjMG1ISGAyKmUGRwCnUqEluUjpB/lrFAvz
	 urZkjw+t2ZWTA==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id E558217E0DBE;
	Mon, 21 Dec 2026 14:01:09 +0100 (CET)
Message-ID: <3c69d4d4-d343-40f8-9931-b5459e775993@collabora.com>
Date: Mon, 21 Dec 2026 14:01:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 5/5] thermal/drivers/mediatek: Add MT6797 support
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
 <20261221-mt6797-thermal-support-v2-5-3ba853f2f264@protonmail.ch>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261221-mt6797-thermal-support-v2-5-3ba853f2f264@protonmail.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_050113_991787_90707B76 
X-CRM114-Status: UNSURE (   6.44  )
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

On 12/21/26 13:13, Ben Grisdale via B4 Relay wrote:
> From: Roman Vivchar <rva333@protonmail.com>
> 
> The mt6797 includes 4 thermal sensors for CPU, GPU, CCI and overall SoC
> temperature measurements and uses v1.5 formula for temperature
> conversion.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> [bengris32: set msr_sample to TEMP_MSRCTL0_2_OF_4_SAMPLES]
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>


