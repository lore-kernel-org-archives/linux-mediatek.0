Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C003C606A684
	for <linux-mediatek@archiver.kernel.org>; Fri,  1 Jan 2027 10:27:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0EPZIhrR;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=bxfBip1z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=huRNUBcaDyaaN1sO3C2Jww0u/HlJm9nNs1Iy6vO7ytM=; b=0EPZIhrR5gfv74
	dnHhJg/O0qglO6zGAo1i55bWoBR48FWLrl0sfHseUKgJm5tOsJI+/j5fEhwFTmHQfy9JzFE3SBaqH
	/1lov4M2xWCwKcgGYLyD18Vlkj2cJ9oizLIZYE/jGlJDjqu09lyA3cJto8Dihyud6WtJ+/ejS+FPg
	sV6zLBtMFUJ7yuLlGOYCdFRb0j8pplIc0Dgzfq6ZaV7qSojfu8o6Hu5ABAwIoG+NzLN48eK0WD3HU
	/gfqVIBInQxVYmEvZm63Qmj6Ujim1CUocfubYrozJSBxQVmjVqJH3T6c2nvLL5Dps8+65RDYqnkdO
	ekHv0DW2MbR1njDWsRKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjZqe-000000015XN-12K1;
	Fri, 01 Jan 2027 10:27:00 +0000
Received: from mail-43100.protonmail.ch ([185.70.43.100])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjZqc-000000015Wg-0Uqn
	for linux-mediatek@lists.infradead.org;
	Fri, 01 Jan 2027 10:26:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798799214; x=1799058414;
	bh=huRNUBcaDyaaN1sO3C2Jww0u/HlJm9nNs1Iy6vO7ytM=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=bxfBip1zUmlphNXU1kMg3jC6lvW3B69ByI9rqFwZdFXsxDvfVYkgveOmraQBTboX/
	 rDgyHnvVbOpQTSeuNupPFp4F50XKW7jNVIyPflerCTh8pN7dwEaeK82kBD36I5U/GZ
	 Dw6KDtpaGDI0jZwApareCUoI9Ir3cZQV7bw7Jpd9Z4Ujk2GNQCiGuJWiiJlkERBnAP
	 6umye7u3sJ6PxGduj8iLBLrvIQst+nDFrePc1eIWdd8/H62VhofqHUOeTusrefKaFw
	 Gc5IBe7L80n8ipblGCkUKTRww49pfOA9chMUc5VT6pqZmruv4Qp4+LHz8P+5P3lRLQ
	 2cq66bfbuUdUQ==
Date: Fri, 01 Jan 2027 10:26:49 +0000
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Matthias Brugger <matthias.bgg@gmail.com>, Sean Wang <sean.wang@mediatek.com>, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 1/2] dt-bindings: arm: mediatek: Add Volla Phone 22
Message-ID: <6_xSoSEs9Dn9rhFk_z_nnqitDh76xYh25czXjSQLL_kX4C4MHcoFFrskA062un1P4vI4DW0MCojKS0f2km7QivzbvJZbRYTQQNQToHC670o=@protonmail.com>
In-Reply-To: <20261231-mt6768-initial-v1-1-fa7d7b7e6a12@erikinkinen.fi>
References: <20261231-mt6768-initial-v1-0-fa7d7b7e6a12@erikinkinen.fi> <20261231-mt6768-initial-v1-1-fa7d7b7e6a12@erikinkinen.fi>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: b739a4d5c58ef134ec4dd62612cfe80e3b930935
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_022658_308771_D2BA3D8F 
X-CRM114-Status: GOOD (  11.41  )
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Friday, January 1st, 2027 at 2:52 AM, Erik Inkinen <erik.inkinen@erikink=
inen.fi> wrote:

> The Volla Phone 22 and the Gigaset GS5 share the same ODM design. List
> both models before the SoC compatibles.
>=20
> Use the MT6769 compatible for the MT6769Z and retain MT6768 as the
> common platform fallback.

Is separate compatible really needed? mt6769 is essentially mt6768 with
exactly the same peripherals and register map. They're mostly using
different speedbins, and this can be handled using efuse parsing, because
otherwise we'll end up with mt6769t, mt6769z, mt6769i, mt6769j and so on.

> Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
> ---
>  Documentation/devicetree/bindings/arm/mediatek.yaml | 5 +++++
>  1 file changed, 5 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/arm/mediatek.yaml b/Docume=
ntation/devicetree/bindings/arm/mediatek.yaml
> index 37189fb177c7..c1560eb0685a 100644
> --- a/Documentation/devicetree/bindings/arm/mediatek.yaml
> +++ b/Documentation/devicetree/bindings/arm/mediatek.yaml
> @@ -58,6 +58,11 @@ properties:
>            - enum:
>                - mediatek,mt6765-evb
>            - const: mediatek,mt6765
> +      - items:
> +          - const: volla,mimameid
> +          - const: gigaset,gs5

If I'm not mistaken, this phone has 'rephone' codename.

Best regards,
Roman

