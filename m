Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65726606A68D
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 11:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Hq5aQs9M;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=OJoOGjYU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zHMCPS7/c2r49YTyU5lqWNX8pJHkWUnL52Osorcc3oY=; b=Hq5aQs9MTMnZ3V
	pKtkPaYlsXIj5ITNn3x4By6iOowAjU/h5a//o1e6Awk+B/dfbAAXageGbd4VszEML89/6yvPAQPux
	AFdkXzoPJueV8zcMoDWeisK4fiUPWHvTeRfFu1SbYQ2q7x9ElXULFNXDNH30QR9Vw3SgZZ/wUorQs
	xWPWBmpVud6etSMIuCdOFIBbRb01CLqNh2D93GuOEJpKdiGNb3tmRRO76vAdWaaONKfg9SB5rEelL
	GBazxgjszn0riMQAhheYTNZvPONcnKxqaa4yEzlcN6+uYkbLUsErHBak7j5Vu/juba6pfzUhO/0zg
	7r6mIO8dP8YZfHE6PsuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Bh-00000007LH7-0TQ2;
	Mon, 14 Dec 2026 11:25:49 +0000
Received: from mail-106121.protonmail.ch ([79.135.106.121])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Be-00000007LG5-1wOV
	for linux-mediatek@lists.infradead.org;
	Mon, 14 Dec 2026 11:25:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797247542; x=1797506742;
	bh=zHMCPS7/c2r49YTyU5lqWNX8pJHkWUnL52Osorcc3oY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=OJoOGjYUcgYhWeLOhGcDIkeE7pcuBHgsI6DV4hZkCYctGoSWOfvB+Ch7kPH11XFaH
	 QFrCQ6D8Ff0nuAPNA9jY0tpwgaKT3G8TDKYHUWmGN/P1Q1XUDjAMiOU0zlOanJPSKM
	 W/kPG6RKmQgHKulRCAX9sekjEzstGgaLEQDu3uNMuFS03zuStKcqd4swt5tKTyk5xy
	 EcVzTFecRYQepBUNQ7S/k81qgAKKBoQ53lWK+YWKj6CwnZrnAdyw+4Y+GY6E+vER8C
	 I4o3AxbbMmY82n3MIzCfYtSoNLw/kuR6NaX2TV0ClyG/fLU99wENxGy5BEgiEivOS0
	 fXdjqYF8fbrBg==
Date: Mon, 14 Dec 2026 11:25:37 +0000
To: bengris32@protonmail.ch
From: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Matthias Brugger <mbrugger@suse.com>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org
Subject: Re: [PATCH 4/5] pmdomain: mediatek: Add support for MT6797
Message-ID: <WgtFZzztuTet4alqG0J9cFg3JfE52viFGxyfQ6Aj9cvJcOM8Mo5KLmFU4QVTbYEN2IrK7NTgwgN5NaksJ9_GITK-Miu2p06eAqEujyZhdZQ=@protonmail.com>
In-Reply-To: <20261213-mt6797-power-domains-v1-4-2bb5854f6ed2@protonmail.ch>
References: <20261213-mt6797-power-domains-v1-0-2bb5854f6ed2@protonmail.ch> <20261213-mt6797-power-domains-v1-4-2bb5854f6ed2@protonmail.ch>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: f2a367b10923eba10e0d7aabc898fa31aaf290ee
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_032546_681379_9B0AAEF8 
X-CRM114-Status: UNSURE (   9.31  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sunday, December 13th, 2026 at 5:26 PM, Ben Grisdale via B4 Relay <devnu=
ll+bengris32.protonmail.ch@kernel.org> wrote:

> From: Ben Grisdale <bengris32@protonmail.ch>
>=20
> Define the MT6797 power domains for the mtk-pm-domains driver.
>=20
> Compared to the legacy mtk-scpsys driver, this also adds the MFG and
> MFG_COREx domains. The MFG_COREx domains have their SRAM power-down
> bits in their own control registers, while their ACK bits, along with
> the SRAM power-down and ACK bits for the main MFG domain, reside in a
> shared MFG_SRAM_CON register.
>=20
> The MFG domains are kept off by default because MFG and MFG_ASYNC
> require the VGPU and GPU SRAM supplies, which are not yet supported
> in the tree. Later patches will add MTK_SCPD_DOMAIN_SUPPLY to these
> domains together with their regulators, but for now they are left
> without it so that the driver can still probe on existing boards.
>=20
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> ---

Tested-by: Roman Vivchar <rva333@protonmail.com> # Xiaomi Redmi Note 4 (MTK=
)

Best regards,
Roman

