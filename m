Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A80C606A326
	for <linux-mediatek@archiver.kernel.org>; Thu, 24 Dec 2026 10:52:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Do7jqBFK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=by0hiqrV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9reJyBvkpVfz/n7M6B0EZWnddnm4VtmWzW04cze+quY=; b=Do7jqBFKHr+pZ2gLOJep8elNU7
	eQUkaGHBbPcdEHtvqE1MWwGROIORWWLgyUqklCwXTOUfAZatC5vXDwZIhsSryu4VHlQQSVQ2XtSre
	l0vrTJdPUQdiyy+FYY9EKpKTE47OrWO+aW85iFPoMMD4LaYqcKS1GgRsu03J/E2y+nhVY5aFFG67y
	5sApoh6Na4xg4YqrcEGrWc5LucrXXF0lrqznUGnA5BZtGrW69ckXeJAAwdMg3wNseAyiZDGxqXHp7
	RgwtCtQ5GUvn5l9s0ljls5sWJomT/5QebqhQxqjEbbl55vctHAZbozlQueLb4DrlbkGFKpsUcEGcb
	W64z61tw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xggQV-0000000Ew0M-1Szs;
	Thu, 24 Dec 2026 10:52:03 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xggQU-0000000Evzi-0r4B;
	Thu, 24 Dec 2026 10:52:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 581DB61CD3;
	Thu, 24 Dec 2026 10:52:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 782EA1F000DC;
	Thu, 24 Dec 2026 10:52:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109521;
	bh=9reJyBvkpVfz/n7M6B0EZWnddnm4VtmWzW04cze+quY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=by0hiqrVjzXPtXVCfDgrcl24FKknDq6FWtl6CrwKKo2ZD5Zbel3sICggodX4AtvsE
	 rKZqAD9zhfuPHdabcSj/PwTTr7phlrGwnHZc2mNdUicyY12JKI7EVZqV1AEUcLS0O4
	 wuCn76fM1kbKHw8JoHQSnCmYwLz/ON7iVp6CuArADi9E/cR32bJM+EPh5+CpWtQz8h
	 G0YKOGh7simAVARHq1Xm6t4FQa3mw4AlJf5/EayLpcAc6TAKeuhqkYO248X5/yp0KC
	 BL74tK832iiu3+Gz1NXAET7m3cmOtkiJ3TX31TEzMjkJrma6NsHq61C28v1DRihNZ5
	 vYLSK17krtj2g==
Date: Thu, 24 Dec 2026 11:51:58 +0100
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
Subject: Re: [PATCH 1/2] dt-bindings: watchdog: mediatek,mtk-wdt: Fix MT7629
 compatible
Message-ID: <20261224-certain-parrot-of-courage-aa7eef@quoll>
References: <20261223095529.953352-1-akkun11.open@gmail.com>
 <20261223095529.953352-2-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261223095529.953352-2-akkun11.open@gmail.com>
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

On Wed, Dec 23, 2026 at 06:55:28PM +0900, Akari Tsuyukusa wrote:
> Since MT7629's TOPRGU reset layout is not compatible with that of
> MT6589, so commit f20038554558 ("watchdog: mediatek: add MT7629 reset
> controller support") added dedicated reset support for MT7629.
> As a result, `mediatek,mt7629-wdt` is no longer compatible with
> `mediatek,mt6589-wdt`.

There is some mess around this, multiple conflicting patches from more
than one person.


Best regards,
Krzysztof


