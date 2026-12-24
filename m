Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 897D0606A337
	for <linux-mediatek@archiver.kernel.org>; Thu, 24 Dec 2026 10:54:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ExjjM77V;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQdQZCgg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MYqWWfMvW3I4G67bphLh2LxOuHIVvmNg5WnLCjOS0FE=; b=ExjjM77V/XNWOwxxZGnZCrEFu7
	C9QnmQdajfH/tC/IdBrZtErR/MSQWL6LTvDYKw6EJ1atgU960+2ldYcABor4eTRat7BPDSL7EmVPg
	n/th3DQhqCAmd+sjvd2hgBeoESqvw3f40XBY3KhXSB/x6mOR77p4Nbmpt93MeEwMIDhyxlZO3QXIj
	jPf4t7wmcLTTPIKzUtSPOC9rWNpVzVvGtB3Qd7hjhmKbbeP8GRr17N/DnWZhoBJYQpsWC6y+T/Khx
	zFSmXrnAzsckTrPaAWV0gJrXau81VOMkH0whe9wZY/Jfl4NSp2fpXJzoTRAoAFRQVLbrVePE3Ly3i
	QY0wulPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xggTF-0000000EwKX-1Cw3;
	Thu, 24 Dec 2026 10:54:53 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xggTE-0000000EwK1-0LiO;
	Thu, 24 Dec 2026 10:54:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 86CEA61D71;
	Thu, 24 Dec 2026 10:54:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C0D61F000DB;
	Thu, 24 Dec 2026 10:54:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109691;
	bh=MYqWWfMvW3I4G67bphLh2LxOuHIVvmNg5WnLCjOS0FE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KQdQZCggbgCHqLj9P/qOhIlulLtXK4xBt7YOUtMNm5IMgEA34cvOk9WO+PJc5Aklz
	 3/00Ef2h/8Y16taVgc4YJLL3e6RVLbEyZ9Oj8ZVzT/yMYgIbkRJTuu0SdvQ5sNKMMw
	 4inJzCwfGmZ1GBMOIf0YchO6nvj9Cmi2pGgRINpAl22pWG1oIxB9cIOFnvQXlplZlK
	 7jZM4o4kaVPmrZjsrVfayIXlafyuLgVV6VDRND+iIDANfEY0EGTGtTNg+GzaTKXa3Z
	 P4sXn8V1M/OBIu0NkHfFl6nl5F24DT7yoj0CkkFXfSuVoIxW8iNm/pY6H+7+GRCJOF
	 nW9uPeLT6Jwwg==
Date: Thu, 24 Dec 2026 11:54:48 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Akari Tsuyukusa <akkun11.open@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, 
	Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Ryder Lee <ryder.lee@mediatek.com>, 
	Chuanhong Guo <gch981213@gmail.com>, 
	"open list:WATCHDOG DEVICE DRIVERS" <linux-watchdog@vger.kernel.org>, 
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>, 
	"open list:ARM/Mediatek SoC support" <linux-kernel@vger.kernel.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-arm-kernel@lists.infradead.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-mediatek@lists.infradead.org>
Subject: Re: [PATCH 2/2] arm: dts: mediatek: mt7629: Drop MT6589 wdt fallback
 and add reset-cells
Message-ID: <20261224-gentle-gaur-of-science-e3fac1@quoll>
References: <20261223095529.953352-1-akkun11.open@gmail.com>
 <20261223095529.953352-3-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261223095529.953352-3-akkun11.open@gmail.com>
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 06:55:29PM +0900, Akari Tsuyukusa wrote:
> MT7629's TOPRGU reset configuration does not match that of MT6589.

Does not seem to be true according to
f200385545586f8a5979af3ea73d6900af7943f4 commit.

Best regards,
Krzysztof


