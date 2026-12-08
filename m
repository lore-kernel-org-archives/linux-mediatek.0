Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DBD5606A335
	for <linux-mediatek@archiver.kernel.org>; Tue,  8 Dec 2026 19:00:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TK6TdzUr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNufq16w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gRZdVmtWDQmjtCxQamoIc1H3uxwFvb654GMiK1JwxCQ=; b=TK6TdzUrKa0w3dSYxJR0IT406x
	z8EPeYI4ojiMf5L4geNz2mzNwjAi5Uw9aWSjKG6oqbsy5ig8jU9/BnopfkZ6ouu1vQBess1xOcgvA
	SJ1qdDDiPvbTytsK3QGhv7EyDdLNew4ztUtvU7lekuzFqoJDi2KivS6QqxXDN558he1Zq54pUqiiA
	y9k9c5bvjvBhEafYrG5rzil2GoMiUAkFjIY7yfIfh9Ww3PiJts1iMQ4isbOwuj1kbnBn1pBvCFCXK
	wZ3Z2RLmryGgWdSloV6s96/vA4SsiZ30eBxLaWENTmiBOa3ewa4b/NVh6z5EBSp4GymSlWTHrZiEh
	Lo+ovyFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0Pw-0000000A3Si-0hGy;
	Tue, 08 Dec 2026 19:00:00 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0Pv-0000000A3SU-18gh;
	Tue, 08 Dec 2026 18:59:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DF5DD44210;
	Tue,  8 Dec 2026 18:59:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7ACE21F0092B;
	Tue,  8 Dec 2026 18:59:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756398;
	bh=gRZdVmtWDQmjtCxQamoIc1H3uxwFvb654GMiK1JwxCQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cNufq16wD11HEghw4t7X9W5wV2UqAsibibh7I2CJlXOFhLlLAhNMZeSXzI1XbxwHD
	 WOBTQH+R6S6n/enzzGTQO2okLCNLc2btakBSHwuFXcnYPmBvcKDESrxG7tWrPRp4os
	 xAklsNA2kj4A37nIovlBlNSh2e2jCF+KTvKXxKTJ/cmv2fJc0VCvK7qLk3Vh4aZPM6
	 v5DEp6nMIyrabY/RWJ0rP75dvc5fCz/gQhcwtkUK3Qrq5ePAezWc+ZaPxwsnqY/sJ1
	 hZS15ZB7o/KqqoR7abvJimSu9RAyL3Ul0DRRp7k4GKxlgVh/A+vspalcOnMd51Nndt
	 +ecJM9IdI/4wA==
Date: Tue, 8 Dec 2026 12:59:56 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Ben Grisdale <bengris32@protonmail.ch>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Sean Wang <sean.wang@kernel.org>,
	Andy Teng <andy.teng@mediatek.com>,
	Linus Walleij <linusw@kernel.org>, linux-kernel@vger.kernel.org,
	Yassine Oudjana <y.oudjana@protonmail.com>,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 1/4] dt-bindings: pinctrl: mediatek,mt6779-pinctrl: Fix
 MT6797 drive strengths
Message-ID: <179675639594.1882796.12503321839063163865.robh@kernel.org>
References: <20261202-mt6797-pinctrl-improvements-v1-0-86e87235fcb8@protonmail.ch>
 <20261202-mt6797-pinctrl-improvements-v1-1-86e87235fcb8@protonmail.ch>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-mt6797-pinctrl-improvements-v1-1-86e87235fcb8@protonmail.ch>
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 02 Dec 2026 16:46:59 +0000, Ben Grisdale wrote:
> MT6797 pins support 2/4/6/8mA, 4/8/12/16mA or 2-16mA (in 2mA steps) drive
> strength, depending on the pin. Allow 6, 10 and 14mA.
> 
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> ---
>  Documentation/devicetree/bindings/pinctrl/mediatek,mt6779-pinctrl.yaml | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


