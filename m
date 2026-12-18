Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2CDF606A690
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 10:38:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NWoBFl0Y;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=PXWdnzif
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jod2tLSSr65wLsV8DDqEi9ZraGeSZ3QSXyBDP33MK5o=; b=NWoBFl0Yluy0A5
	f8PMk/0wh/85TRYIECKBRDRxjzf2cb/EQUG8OUlh2oJhq8/1S85PXtdB2SSrLysLV3pCRR4jhN6e7
	/mb7xjzXIL9+Z2eZL07yAuz5DsgbCA3pDDMO8AdOmdGPSZysdnYKRPRBmrNYsYojzY8ff2P4po5iK
	vIP6abGTNs5Z/7kBq52Z4myj+LJaydwvUwoy5/PMFygqQRWpIWD8VEONlSw15MHqU57V72GeU/jPi
	pT5Yqs2+0N8xbGIw55ey3Kgc/RFL36XF9P0Cbaw4wzn5MmmWv9O9EoY1hbHaByPEsQ7Q5JAYjtptK
	jRgngwXPBcLOnG593d8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVLm-000000023ZZ-2TdC;
	Fri, 18 Dec 2026 10:38:10 +0000
Received: from mail-244121.protonmail.ch ([109.224.244.121])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVLk-000000023Yf-11aW
	for linux-mediatek@lists.infradead.org;
	Fri, 18 Dec 2026 10:38:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797590284; x=1797849484;
	bh=jod2tLSSr65wLsV8DDqEi9ZraGeSZ3QSXyBDP33MK5o=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=PXWdnzif3uTt1GamPLA9fC3559ehctZ4WtQBdaUxSSN425jNNizLJz42MpIRKRqgh
	 EP2xiRq1t6wEYiUoKirPMWAP+SLHJz7KJU/Q2f2zbJUoIJDsPUTa2lA59xeO5wtcop
	 rxjNdDRqOyqLZfIc7Q0x8q96jClByk9/5gJpMwnXcN2qxMR15K7bnjskIRbZaJVkS/
	 fwIdGgJF/5Sxk3JasNRAJ1YB3mWxX5sRg05cKjiX3bUatmZlsgI1BTTdX0vE5J7BGB
	 dTBf+3B49oTODVfs+Xoom1LD+TcIN11sO+c3PbYyosEF30woVmNpiIUum7+M31nf/8
	 5ysVDvPiR27UA==
Date: Fri, 18 Dec 2026 10:37:04 +0000
To: venkat.yadlapati@yahoo.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] watchdog: mtk_wdt: Add MT6983
Message-ID: <prH-OPhVdkP3J7r_XvOyQckSNgzO3SL-VOrLr_eELX0zKjyPGtTwICmJOI2BOCogYNrin9FIhk0DtjNTPgnxSMxMoGlUx6xNhxjvkafPSq4=@protonmail.com>
In-Reply-To: <20261213-aries-wdt-v2-0-8c7bb9d40275@yahoo.com>
References: <20261213-aries-wdt-v2-0-8c7bb9d40275@yahoo.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 525da747dd04234f9080e376a7b69a9a7f0deee1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_023808_444319_BD3AE2BA 
X-CRM114-Status: UNSURE (   9.09  )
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

On Sunday, December 13th, 2026 at 6:50 PM, Venkat Yadlapati via B4 Relay <d=
evnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:

> Add the watchdog of the MediaTek MT6983 (Dimensity 9000), as found on
> the OnePlus Pad. v1 only added a compatible with the MT6589 fallback,
> but the TOPRGU reset layout of the MT6983 isn't known to match the
> MT6589 one, so it is now a standalone compatible like the MT6895 one,
> with a driver match and no reset controller.
>=20
> I used an LLM-based coding assistant to help write and split these
> patches. I reviewed every change and tested them on the OnePlus Pad.
>=20
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---

The series is

Reviewed-by: Roman Vivchar <rva333@protonmail.com>

Best regards,
Roman

