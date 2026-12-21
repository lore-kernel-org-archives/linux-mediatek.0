Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E928606A339
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 13:00:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EeUBHK37;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=KSXgUmt2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kLfCdcyXjUurV5WnIcUTIGRY1sg+9PnbD0QpwY24PmI=; b=EeUBHK37GtFkOc
	VeDxDUfd76F7v+ieeqSkTxi/OUKG8/9Ic2NcCs8JHOT5Ib2xjwLSVvTaJhvy6ugBCiKhhKxYrEUVg
	xm6fbLb/BqQ9zO6WWYJQyrrpv2oNGfTCQEAonCZTlRIY9VCQupRSDDIAqcpBkQJQgNwOBxorL7V9U
	riFTmaDxuWz/J1z6FR5jsh+3g5ro6d4FDzJuxBCJM73ORyUI6wpK7t7iIKlpyfhylUTTCw1ajYOHx
	Qgmh6OYldb0C9RIRHluReNp3wY+UPqWJ7m2jnKrqcwKH+VqSyXZLp2rGd77+6SQ9jXb0TOKSZr5hF
	ZBoRh9YyMOsjmt469bUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfd0U-000000082gD-3HIa;
	Mon, 21 Dec 2026 13:00:50 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfd0R-000000082ec-3VwR;
	Mon, 21 Dec 2026 13:00:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797858045;
	bh=GSmxrozhI75avmE0q6ABEXuHppkScmbM/y++AEAbPUU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=KSXgUmt2Nv0S7s8g26t0XOnBwXBJ8UFVuecC8+GhUvFNaFbInPrIchZNi/gE85sJ8
	 wygpT6V7figGzKSQ82JXx5VASYOk4/DwT/pAvBlVUTfKGzI2Iu2iJWzzkVwps0Z1PV
	 erkHKwnO/BnAKMS2R2x6MYrrcAiZv60L4zSGuOjuT8QA21Us5Qq0PAumYx0INVdATr
	 tlxUdVjKTwRzgzybTaGC7vNsy4tJQeF8HOKNnCFZDTSpiKpw4W84kKxxhxPqknZIn7
	 ZBZu+ibTpzCKZmWXPge6JZBRY2BRD863wk2Rp+YjwRYUmM/A+wPCv4/Lkyo+S4VOAU
	 VJsPs35aLfOwQ==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 2A7FD17E0DBE;
	Mon, 21 Dec 2026 14:00:45 +0100 (CET)
Message-ID: <fd3736e2-e4a6-4b12-99f9-fec463a01c3e@collabora.com>
Date: Mon, 21 Dec 2026 14:00:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/5] dt-bindings: thermal: mediatek,thermal: Add MT6797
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
 <20261221-mt6797-thermal-support-v2-4-3ba853f2f264@protonmail.ch>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261221-mt6797-thermal-support-v2-4-3ba853f2f264@protonmail.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_050048_751791_E62D711B 
X-CRM114-Status: UNSURE (   5.73  )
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
> Add a compatible string for the mt6797 SoC.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>


