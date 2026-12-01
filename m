Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B48606A32A
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 08:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3bVBguFf;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=fqTamfbN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SZuNP7o3L1ix7ZZ9oGCkhcuuZ2lp1ZlBJ+RZOLE0hiw=; b=3bVBguFfAI6LK2
	Tn/Ha1/NHt6VZ4F2xKvKxBRKq7CKVSxMhFDI5d2eekYRb46F09hNjj2Ti+e2WE+a0VT8a9anFBQhx
	vnLS0oUn5FDjqBQDVaerx4Vy62NpaM6V8fs3Nps5DekTgeZTZkoGpom/OkKGMakjOCMA/5nrZG8DB
	8ZI4e8wm5F24CgKkvh1OTe0CwAoB+08VrBTCdE2mEyFQ3ByR6eg8OcXblKlsZadqHZPIULlIU2RSn
	GC6eOAdmrlubfNJuHlCqo5rAKPkn7lOQXcFBTHQ4fu8hb9sqHnm4Gn8CqSN3KzX24rBGAC9ayqZFJ
	hmyDOIVcWe1rx6DP2gNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJe2-000000075b0-3Q0b;
	Tue, 01 Dec 2026 08:55:37 +0000
Received: from mail-244123.protonmail.ch ([109.224.244.123])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJdq-000000075ZL-2otW;
	Tue, 01 Dec 2026 08:55:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796115311; x=1796374511;
	bh=SZuNP7o3L1ix7ZZ9oGCkhcuuZ2lp1ZlBJ+RZOLE0hiw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=fqTamfbNrrcPxauXfoJMgHzo/4fn1iJqMMG3vB6/lC2umQMCFW8vgT6Et8OoksBKY
	 fQ2OSCltp+a+wZaGeEaMhyvujYU2JSQxzngt23GNtl6NgGSrKWgqpoEr5ZxTm30taB
	 YLaJXFzXYwTgiiz9S3+hgLcfyk8ZA2vzsa7TeECIGT01MxPRcG15W8YsHNbb4im0Bq
	 kJ8C4VAkasmT8yFA0v3D7l+N1y+IO0srdo+hj7xxlIEP/oA6XRogrXs72Z4ARxIuJH
	 BUZ853yswqkU/JFirwB1OpTRoe+yzxSP2u/Scu1kTX7Q2QQREuR8lDPIk7aMVkuzAp
	 FIJjojZdCo0Sg==
Date: Tue, 01 Dec 2026 08:55:04 +0000
To: iasnezhkov@gmail.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: broonie@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, leilk.liu@mediatek.com, me@adomerle.pw, devicetree@vger.kernel.org, linux-spi@vger.kernel.org, linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] spi: dt-bindings: mediatek,spi-mt65xx: Add compatible for MT6789
Message-ID: <7OBf8-EX63pSAPtqHY5XnBUbcG6tlajPzw45yI-jcCFLyElAXEW_Q_htwmvm3IEcsqPdThsKP3EabLGgsLIO88SSCwdDVxzrNPLLgB3F-Cc=@protonmail.com>
In-Reply-To: <20261127030542.11696-1-iasnezhkov@gmail.com>
References: <20261127030542.11696-1-iasnezhkov@gmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: a5123a458b613cb7fa0b570eb948c1842b30529b
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_005514_869790_717B5A47 
X-CRM114-Status: UNSURE (   5.32  )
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

On Friday, November 27th, 2026 at 5:05 AM, Ilia Snezhkov via B4 Relay <devn=
ull+iasnezhkov.gmail.com@kernel.org> wrote:

> From: Arseniy Velikanov <me@adomerle.pw>
>=20
> Add the SPI controller compatible for the MediaTek MT6789 SoC using
> mediatek,mt6893-spi as its fallback compatible, as MT6789 SPI is
> programming-model compatible with MT6893 and needs no driver change.
>=20
> Signed-off-by: Arseniy Velikanov <me@adomerle.pw>
> Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
> ---

Reviewed-by: Roman Vivchar <rva333@protonmail.com>

Best regards,
Roman

