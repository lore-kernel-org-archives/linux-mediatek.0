Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9693D606A332
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 11:18:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f74szHCc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U5oede95
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5yQGKIu4iOouIqCNrxWt0yolP5N8pl8kdOyjLbX6X5s=; b=f74szHCcVunxZbzyY9F65X9Ac2
	nBK8tMR/hO1HIDxXKEQ2HFmhts+onMBq7efJzci8jikS4dd5XO1quEk1Ommt+CzBy8TzRnQraIWLN
	NVyKr3vAEmcpsQcKwwSGA5H1EUZg/e8CYn/SeFl/bbj4UwKSgI62/Ev7xAfEtqTmpp2UIex/cV9Fm
	5uTXYV+Nq2jOIyO1PD9VY4ky69ZjVNWi+OteWqsO9lh7GEpIvkiNnh1mN5+vgEloPOuF1iuZiQ6pv
	Aa/Z85AovOI4AHoXQ/heTV7h/jLols3L3HzFoeZXOZpm1mxyROTRXQ18bVHNPSSFVQuycK/f4/S83
	1TJTmkOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfbPj-00000007oYV-1PsS;
	Mon, 21 Dec 2026 11:18:47 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfbPc-00000007oWw-0KuI;
	Mon, 21 Dec 2026 11:18:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AE20F44D3E;
	Mon, 21 Dec 2026 11:18:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1165D1F00AE9;
	Mon, 21 Dec 2026 11:18:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797851919;
	bh=5yQGKIu4iOouIqCNrxWt0yolP5N8pl8kdOyjLbX6X5s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=U5oede95DXCOpUL0Fop7KXyMmIAwytFxkEpTr8kQXGx0si+neHkyxsptLiwOAD3s+
	 8WDEP9/h1qkwQVbxJiPvaxXlFSDZdDOsB0L/80xWlVTMKiuv1n7OhwNM/Y94s59dZ4
	 z5DHzoTHNwVKVmUD6MrDQEM8YrHSsO0Pbow3oy5ob/+nT2cUfk6TMYg7kakOc4MOyZ
	 vAb9i7JcZQwvktgM3Kw1u5TLTSHOrD9R/XiMuBpt9b4FbKqM8n/iOIrEGlXUfpkpvJ
	 H5TRkXtRbjX8xo2AP0cK6Kvz+ZYKOjvFjlwKMINR64PGDg2AdceyPaqQpcFrOWi/wO
	 WKoSBA0NVaZTg==
Date: Mon, 21 Dec 2026 12:18:36 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-leds@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH 1/6] dt-bindings: leds: Add Awinic AW36515
Message-ID: <20261221-cryptic-loutish-basilisk-6c3f5b@quoll>
References: <20261213-aries-camera-v1-0-88d84cb310dc@yahoo.com>
 <20261213-aries-camera-v1-1-88d84cb310dc@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261213-aries-camera-v1-1-88d84cb310dc@yahoo.com>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 02:04:59PM +0530, Venkat Yadlapati wrote:
> The AW36515 is a dual flash and torch LED controller, controlled over
> I2C, with an enable GPIO.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  .../devicetree/bindings/leds/awinic,aw36515.yaml   | 72 ++++++++++++++++++++++
>  1 file changed, 72 insertions(+)

Please follow writing schema doc or any other recent commit.

Missing example, dropping everything from DT patchwork.

Best regards,
Krzysztof


