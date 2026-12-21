Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8968F606A31A
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 12:12:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cecsW40Y;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ZOTfDK5c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hf0hr8PFgMtRB4k8v5HeI7qqro+8hlesWK6/GQlqTMY=; b=cecsW40Y16ub/g
	ki3plbD8gGXCJK3jL+w1ZClOQ+6rqZy/uoaWU/Puq7NmB7cjozVQJ9Aq/a709kmUJoN18oxq2NyTf
	Ejia5jdtYHLfhBM40LcJTDVjoOjxGAHe1ZDRKkGiHxlK9yOZCc5lOQHRLmq3SRdavMlgNtHfyVGpy
	vGxixZffJ2dgCHyhBqB3BxJPbEyoPN3OSigSson6PbYefuQrUrkpnSfQl0JjqRyAtpLqHLktkPIpA
	vSPa//vAltP+n2qb+5F/f/WQUbFQFe6c0Acww+W+5wrmjmPDzOK/MRXfYUD4h5H2P3le53488LIk0
	rlj4eLBYmZxdTh+sGV0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcG5-00000007xnL-0raT;
	Mon, 21 Dec 2026 12:12:53 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcFA-00000007xQJ-1nLh;
	Mon, 21 Dec 2026 12:11:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797855114;
	bh=i1rjV0qB171lb7iZ8lUbCnAhqE/+czMDsEGVeKDlR94=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ZOTfDK5cXUea6ttxmkDjySNDeo9sCbc53pzm078cv2kz8SEXDjaWIZSrVEXpvzZzK
	 ywGav5n8jGr9I05jMXu6MU+rRRqLR4CGCNst4XorXQVfddjRTsjUoeQk8jbD/DNbzP
	 /0pM5L3U+8ldRG4Cqcc2Y6DCsLM20hp/yNApVX1AvEhtXf6t1lslVEw2yCMW4Mgn7W
	 +JPZJZ3w1saWtcXhXF6b6qMDbsdn9dRHq6zh+dhSmF2Fyo14+0eGn8L/bxHrju6BRP
	 G/B3PSfTdrAvoWwPTJAxR19Xf6MZ93zrKqdpUjO589t7FHDjleHnzfqq6tu6P1l4A+
	 DnCddFYu9YbzQ==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 7CA1417E11EE;
	Mon, 21 Dec 2026 13:11:53 +0100 (CET)
Message-ID: <ce7739dc-dfac-4b6e-b6fc-e4a17029173f@collabora.com>
Date: Mon, 21 Dec 2026 13:11:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/8] dt-bindings: arm: mediatek: add mt6768
To: rva333@protonmail.com, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 Sean Wang <sean.wang@mediatek.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Wim Van Sebroeck
 <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner
 <tglx@kernel.org>, Radu Rendec <radu@rendec.net>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 linux-serial@vger.kernel.org, linux-watchdog@vger.kernel.org
References: <20261126-6768-init-v1-0-abc364a2447e@protonmail.com>
 <20261126-6768-init-v1-1-abc364a2447e@protonmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261126-6768-init-v1-1-abc364a2447e@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_041156_653464_F79BC6DA 
X-CRM114-Status: UNSURE (   5.72  )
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

On 11/26/26 13:39, Roman Vivchar via B4 Relay wrote:
> From: Roman Vivchar <rva333@protonmail.com>
> 
> Add Xiaomi Redmi Note 9 smartphone based on the MediaTek mt6768 SoC.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

