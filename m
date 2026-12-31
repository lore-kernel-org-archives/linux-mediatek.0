Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43872606A31F
	for <linux-mediatek@archiver.kernel.org>; Thu, 31 Dec 2026 10:21:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zjJY+tQW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q8pEzTMp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sdqZhhesrB7TAg89/zmMWN4HiP5+QlSajXcvueiFOaM=; b=zjJY+tQWMubUK/4W1qF+g6XNPM
	eRNOFC6YfVOirB/gs8X8Pq3+rtESxxnWA6qAO8n62zERwfYrFR5C5IV8RvMg8yPrge7mzjLn5UFHF
	IYggZnI/xbRvVTQXXd7WtYFiwASGgNWhS0Oui4Kxp7Xywj547tWtaOn4tTnZcSB6xmoJFn4vDRNGh
	2Q6syDzCVv+iLOfjpqHZ4Ul+t6AP2FLnWeJPGkkhzJvpfJyT+p6Hzf9Iqws11LGcg2MHzUXvPnQPj
	XI7sm/9ElOM19w+18WShAvN8pKh6i/BaYy1QNYUgePviKjkobCKSvE46G2+92ysI3oqw2QGDeH7rt
	s7YXWz+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjDI5-00000007CM5-2T0n;
	Thu, 31 Dec 2026 10:21:49 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjDI4-00000007CLs-1IPy;
	Thu, 31 Dec 2026 10:21:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BFC2843270;
	Thu, 31 Dec 2026 10:21:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A09F11F000DB;
	Thu, 31 Dec 2026 10:21:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798712507;
	bh=sdqZhhesrB7TAg89/zmMWN4HiP5+QlSajXcvueiFOaM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Q8pEzTMpPoBPM17zwhqlN18tXruWyNOnWCpAjvdR0VxaHtJQAzjCXaxvmHzw1lR/j
	 JGDRs/s0MWVdU88XFRqRn+6AjJMdqi6lvRXnoD4lrHkLip4bclCBmTce1LxAqhCCHf
	 ogexz2/1sbSNPHv3xV4LrV6rjtl6GCpJAwhIJkLeFZn1CygTPwVlrQduy4vMJ8PVjm
	 WIpGOWxmK6CjSi32iSYjV5bSRYTOafnRpUOztHa7mnDSjr+LHXQKZuvBjs8tKa7fmU
	 bkj8BpeMQYWK7ZzF+RailyMm8pizPbKKtuD+YcRmY+9nkoDP9z4YyWMBXODZJ3YqrT
	 r+IFEL26yGD0A==
Date: Thu, 31 Dec 2026 11:21:43 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, ChiYuan Huang <cy_huang@richtek.com>, 
	Andy Shevchenko <andy.shevchenko@gmail.com>, ChiaEn Wu <chiaen_wu@richtek.com>, mfd@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 1/2] dt-bindings: mfd: mediatek: Make the MT6370
 indicator optional
Message-ID: <20261231-brown-cougar-of-painting-02cafd@quoll>
References: <cover.1798619643.git.erik.inkinen@erikinkinen.fi>
 <393d7461b7cdc2d3d85d5c48e870bc937ab79643.1798619643.git.erik.inkinen@erikinkinen.fi>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <393d7461b7cdc2d3d85d5c48e870bc937ab79643.1798619643.git.erik.inkinen@erikinkinen.fi>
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 10:44:38AM +0200, Erik Inkinen wrote:
> The Volla Phone and Volla Phone X use the MT6370 flashlight outputs
> but have no LEDs connected to the indicator outputs. Requiring an
> indicator node makes both device trees fail validation.
> 
> Allow boards to omit the indicator node. Keep the existing constraints
> on the node when present and leave the flashlight requirement intact.

The indicator device is still there, so I would expect node to be still
present, so driver can probe and shut itself down.

Best regards,
Krzysztof


