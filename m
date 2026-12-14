Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B082B606A334
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 09:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ayf6XkZ+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLJWcJwI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=we3kxjakFKsdOZ3fF7zFjdR2G4oFLitoyaJUsWWk+nM=; b=ayf6XkZ+vxjFuFPMAOe+spADWg
	dbiJe/mFikuWWIkf4HE6U3jGjnZHrDY7kxUQP9QFRf+ec/NKIe8SyEa4bk1IpCHRmITurb61l/gIM
	jtghUU4Hqo2m6D+ZVnbh8S+9fTqXGr3WrRwW3DNPZfFAh5btczcNoeqYIT9rMVTAehAC+ZVtvdbAD
	8z3bDm93YrppGiyoUwFpbN2OI7c+X8UBMWEVswwusOSxOwqEiyjqYcwWoHgmjCeBtz4DAs18TGjOV
	6nAqpJ/bQ3lsTvnei7ZhBiB/wMbN1nI/qpLweBn0ztRpUO/GqCwBddT+GuwGzo/gy6kMNKVV9DSTG
	Vi7Ilw+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2M1-00000006umY-0g2T;
	Mon, 14 Dec 2026 09:28:21 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2Lz-00000006umJ-1DtD;
	Mon, 14 Dec 2026 09:28:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CBC7743254;
	Mon, 14 Dec 2026 09:28:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDDC21F01563;
	Mon, 14 Dec 2026 09:28:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797240498;
	bh=we3kxjakFKsdOZ3fF7zFjdR2G4oFLitoyaJUsWWk+nM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dLJWcJwIRbl7BA1qZ2EjYBORftPVFLdrov/pN07KP6Uc3NUdGdiHA2e3+T9EMCzv+
	 1MU913ruiKsPh9cxjbqFxOiTaEgVtAEck/X1NZ5NzvBZzkc5Yw7kdhxR4y37Bjo6u/
	 leHZMUpf6L22DFFdqiqNsMU1jQ9pzC9FLnhOkYcOXRfIbgeDIgsygNDElvtZQ4MSB8
	 uSbxQSIcvRVhw8XPQXwe5WYwUvrEZDCO2jhd0kYo4FZMUlC3x20J+qczVpTZ/q4uDX
	 Vjhv79I29gHJn4XK0KZ/l40xmTrOfEXG9H6M9hPtojWdM8b5nS51pLHi6Z3Uf/17pc
	 TXbPUKIR++QiA==
Date: Mon, 14 Dec 2026 10:28:15 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Jiaxin Yu <jiaxin.yu@mediatek.com>, 
	Shane Chien <shane.chien@mediatek.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH 04/11] dt-bindings: sound: Add MediaTek MT6983 sound card
Message-ID: <20261214-incredible-steadfast-bonobo-b9ac43@quoll>
References: <20261213-aries-audio-v1-0-686258d9d0d8@yahoo.com>
 <20261213-aries-audio-v1-4-686258d9d0d8@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261213-aries-audio-v1-4-686258d9d0d8@yahoo.com>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 02:04:48PM +0530, Venkat Yadlapati wrote:
> Add the sound card of MT6983 (Dimensity 9000) boards with speaker
> amplifiers on the enhanced TDM output and analog microphones on an
> MT6338 codec.

Please use subject prefixes matching the subsystem. You can get them for
example with 'git log --oneline -- DIRECTORY_OR_FILE' on the directory
your patch is touching. For bindings, the preferred subjects are
explained here:
https://www.kernel.org/doc/html/latest/devicetree/bindings/submitting-patches.html#i-for-patch-submitters


> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  .../bindings/sound/mediatek,mt6983-sound.yaml      | 108 +++++++++++++++++++++
>  1 file changed, 108 insertions(+)

Oddly this triggered bot's errors, but I don't see any suspicious code
here, so to be sure: did you run dt_binding_check?

Best regards,
Krzysztof


