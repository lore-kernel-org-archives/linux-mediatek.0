Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49662606A33D
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 19:23:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TEm2Ufpt;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=tu4VhL5r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lG2tyZkZ8BqAnN5U/zsbEArtfkckqR1wj2LLLOLJosU=; b=TEm2UfptVkwgcV
	qZHChh928okpucagQ4lqHl2sW9fqeBdhMzZs9aj7fSToBmOrkX1vrlxRc82TPQzCgsMcKF20LS4Ur
	iE824+Sq0WmpjSVhaQ8EcUB0KzeeFlN/kzszTTiBbxdwlu1XcObpeD6urtnDaFsUde//lLDuYTLRz
	cReElYyUHxLcQ+1V/NOr2A9tFuCpVLQfUCFk1qQIJsg4ZJV/eDVde/HD5nr4iodz2eahi0tiDyHse
	3lYgehCwmFJ7G5CywRTloZCZx4FnZBrWCGp74Ozgdk9HRPFpsAwSqIqTODfg0SZqWhU8iLOavLVtK
	I6MaakLuKKyN20pftBkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYpve-0000000Ccrj-3Kl1;
	Wed, 02 Dec 2026 19:23:46 +0000
Received: from mail-24416.protonmail.ch ([109.224.244.16])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYpvc-0000000CcrD-1pSl
	for linux-mediatek@lists.infradead.org;
	Wed, 02 Dec 2026 19:23:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796239420; x=1796498620;
	bh=lG2tyZkZ8BqAnN5U/zsbEArtfkckqR1wj2LLLOLJosU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=tu4VhL5rfFUojVQocj5meHw6qJOP6JxfBzWTt2367ekJApb3qXsVIKNFsnNKA507Z
	 cQw7gM7KRSJDdrwg3m0pBgHTrSsBLoWHswWMswdSW2YuZze3G8dHdCSsT7RWWumw4W
	 Nc6Lgfwno0ojfR1jD8jNrR2f4Qhfl/hPo0xDi/83HSywM+N4p/Coug8dkUdeF1pZB0
	 wOUCvQICYQKqVa1Tt5X1egtI12BVpmvridcyMnqjCzUAj1sRV7KNcuZ+dAl9I/dGVx
	 HyT0KyLhuMWeV0u84K+F9EwVc3sKM9SpHUIEFGiQ1DZb45Fu2s1JC7eTBr1aN1MN4h
	 FvkYE86T1HR7A==
Date: Wed, 02 Dec 2026 19:23:35 +0000
To: bengris32@protonmail.ch
From: Roman Vivchar <rva333@protonmail.com>
Cc: Chaotian Jing <chaotian.jing@mediatek.com>, Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Wenbin Mei <wenbin.mei@mediatek.com>, linux-mmc@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 2/2] mmc: mtk-sd: Add support for MT6797
Message-ID: <wpxsFy-rNcNNGf-3f3703b1B8CMZ2YoZEI0Mr6Si4jl8-alFNqiRbru3G-69oi21QHrBuYN97B5fJh3K1S-L1-OzmINMf8pfiRUUBG8kK7w=@protonmail.com>
In-Reply-To: <20261202-mt6797-msdc-support-v1-2-1e78263a95c2@protonmail.ch>
References: <20261202-mt6797-msdc-support-v1-0-1e78263a95c2@protonmail.ch> <20261202-mt6797-msdc-support-v1-2-1e78263a95c2@protonmail.ch>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 3fa43ef773588dec7eab7b29f941eef1ed86512d
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_112344_693584_15888F08 
X-CRM114-Status: UNSURE (   5.14  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.5 (--)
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wednesday, December 2nd, 2026 at 9:13 PM, Ben Grisdale via B4 Relay <dev=
null+bengris32.protonmail.ch@kernel.org> wrote:

> From: Ben Grisdale <bengris32@protonmail.ch>
>=20
> Add support for MT6797 with a new compatible string and data.
>=20
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> ---

Tested-by: Roman Vivchar <rva333@protonmail.com> # Xiaomi Redmi Note 4 (MTK=
)

