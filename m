Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E05606A333
	for <linux-mediatek@archiver.kernel.org>; Tue, 22 Dec 2026 10:57:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mzgYqTJj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BIa5Mw4w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ispgZ2hZyJsj994aolE7CpW3nWexXc8mJ9ldLFurxbM=; b=mzgYqTJj7ILNrGkuKCZnk9DIMk
	EmWs3auVn5HaZG/QWuhOswGhjWXN+3V3ErSNYO0iZQv1WbM8y3PnW6HzBk/aRhraGjMNjbWXQG/PT
	FLyO3P8FOxhy11I7BlNdkaUf3iEdH90ViAujc0i58i24w3lDN/QObdYWpE8YgtRfXuZ5BHX8ZcPK0
	ZpUT8D0WsCYj8DU3qdST8ZCrarIQ46nJbP7+BdsL5eqZdwjYziYaOIHbWivJejbReQQAiSG3YyE+F
	QdcchIx4ERp61DDiO5fRmfDIGygcgLv+I++Drl6nIZdgbqGu2/tt6zEuLvSUByTGX/DfbG/WKoXmP
	o77KBEEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxYU-0000000ASPY-2zmD;
	Tue, 22 Dec 2026 10:57:18 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxXt-0000000AS7z-19Ns;
	Tue, 22 Dec 2026 10:56:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 98CE360611;
	Tue, 22 Dec 2026 10:56:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA3EF1F000E7;
	Tue, 22 Dec 2026 10:56:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797937000;
	bh=ispgZ2hZyJsj994aolE7CpW3nWexXc8mJ9ldLFurxbM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BIa5Mw4w5RsW4W2AQWqHKlKEOlF4/YT6zxCGUQFr0gJLK6d2pmfDXBv89kmAeQjRq
	 O+0+wJb/dYwmj2YH4gb80t5wLTEfcgcGiJ6sPH9E5vV7w1JzE7SeelPMRMGJtPNxci
	 IeqsdMomn5kTohKUeBO40i6CLv57jOTECENWZ3ggMYtHPVzvNOZRbeuGTqNsdv8e1o
	 N+W1FmpbLizy6Ov9LbTtZXZJms3vgF9XMim3ozSdE61zs4QUvqYQDuO6CgZdFb0ebV
	 Q0bhzTcguSHbRY4nbfQ4whik2aDnnqaSoIB4Sim5wg2Nrsr6R2kNjLxVfAObeEjHwo
	 +o9mqU4RUYTPQ==
Date: Tue, 22 Dec 2026 11:56:38 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Haipeng Lin <jimmie.lin@gmail.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Sean Wang <sean.wang@mediatek.com>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, linux-watchdog@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, devicetree@vger.kernel.org, 
	Matthias Brugger <matthias.bgg@gmail.com>, Conor Dooley <conor+dt@kernel.org>, 
	Guenter Roeck <linux@roeck-us.net>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Subject: Re: [PATCH 2/6] dt-bindings: watchdog: mediatek,mtk-wdt: add MT6835
Message-ID: <20261222-venomous-cordial-starfish-e834bd@quoll>
References: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com>
 <20261218-b4-mt6835-minimal-v1-2-3020a777e8e6@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261218-b4-mt6835-minimal-v1-2-3020a777e8e6@gmail.com>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 18 Dec 2026 00:02:08 -0500, Haipeng Lin wrote:
> Add a standalone compatible string for the MediaTek MT6835 (Dimensity
> 6300) TOPRGU watchdog.
> 
> MediaTek's downstream kernel does not define a TOPRGU reset table for
> MT6835, so we do not fall back to mediatek,mt6589-wdt because that
> compatible implies MT6589's TOPRGU reset lines.
> 
> Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
> ---
>  Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





