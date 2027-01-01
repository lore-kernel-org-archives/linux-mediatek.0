Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F33C5606A31F
	for <linux-mediatek@archiver.kernel.org>; Fri,  1 Jan 2027 10:57:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KFp0L8qZ;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=QUCKt2vp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RgrHQL1K20wcCb1hLI3MmM6ZvUnPt1yQsYTzbhaKTB0=; b=KFp0L8qZZFfzGk
	2P1PBbTuDplmoekYTfknsbzz25/ivmC2716zbm5ONBT4Vv0IiYU3FroNpfAqF4jOp2XPHDOymaCSF
	HbBi2zBzbaqm02qkn76V3HFHw70ChXXVQKHj07K32Hantf8dUNafyFEB1lKtdj8ErknVJKrz9tdtJ
	yg6H5xUqRF2ChgtXmmCURbp2ENmHwXUqY1D7qk+SkDqjFlccgA/kdBPEmqvzUN0pungEuwdCOS9NW
	qFeaDYbHMrFMS8c0JYGx9wkL13M8mOQhiUnSSaQX/U401eAod6czQaTqId8aLH0DCuhNLmINOcC6G
	uv/RaORjOR4zyZHdasKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjaKY-000000017JV-2Vzn;
	Fri, 01 Jan 2027 10:57:54 +0000
Received: from mail-244123.protonmail.ch ([109.224.244.123])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjaKV-000000017IY-1Hiu
	for linux-mediatek@lists.infradead.org;
	Fri, 01 Jan 2027 10:57:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798801069; x=1799060269;
	bh=RgrHQL1K20wcCb1hLI3MmM6ZvUnPt1yQsYTzbhaKTB0=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=QUCKt2vp/ocG6u++7pWJWlzUZJBUQgOidD8lVMKiuRdlUyHkEynSyQfQIQAi9zyAW
	 DSCi/yeD0kUDD0KzGlbxlB0Cwl9vHmtxh7MOvXpgKquNWmyNYqOtM8Pqs17JtCJ5nQ
	 fDLXhUqh2DIFeadlKAbBhVh3PrSEpAW8BaoAjPpwEKe5C/NchLE9V46PNtgXKUYURN
	 j9yzYrKLL8iwJJPMjIQNc1oGkPn4Iak7OrdMvhS/2sfJAYVNvFc6jqpfXPOkVLHyLn
	 nrghYRzz+W3J9gLMG+VN97Hw+bceRXMjNpxctp9cadIu0Eh6d/uli4O4RzPlgBFVXP
	 RO3XGqv9iF1NA==
Date: Fri, 01 Jan 2027 10:57:47 +0000
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, linux-serial@vger.kernel.org
Subject: Re: [PATCH 05/10] dt-bindings: serial: mediatek: Add MT6763 UART
Message-ID: <JHX4SUdlNlI58Z3aL4LT9gdmLyCl9W0gs93TJbKz2cceQEEGhThGr9iHPQ-Nq2WaL7-qYWZxomPzLXAJD1c9KYgPZn6USlliLgBnA_DXG7w=@protonmail.com>
In-Reply-To: <20261231-mt6763-initial-v1-5-5511d03af302@erikinkinen.fi>
References: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi> <20261231-mt6763-initial-v1-5-5511d03af302@erikinkinen.fi>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 58fa6a68f6a7f7b95321f62da7e1afc52bf18638
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_025751_488784_74CDCDA3 
X-CRM114-Status: UNSURE (   6.42  )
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Friday, January 1st, 2027 at 1:46 AM, Erik Inkinen <erik.inkinen@erikink=
inen.fi> wrote:

> Document the MT6763 UART with the MT6577 fallback so the existing 8250
> driver can handle its baud rate generator and register layout.

Nit: dt-bindings are supposed to not depend on the OS/bootloader. If you
have to send v2, it might be better to rephrase the commit message.

> Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
> ---

Reviewed-by: Roman Vivchar <rva333@protonmail.com>

Best regards,
Roman

