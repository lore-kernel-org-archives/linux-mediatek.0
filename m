Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 010BC606A330
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 17:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rn7JTu8S;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l6KZkXqQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=91GQQQqW8jr9YYfHvFkMRD5WQ9t5AJu3OSRqPCmUMao=; b=Rn7JTu8StO4FrRK4QEpc8nNdOF
	pbwaPyr+EcGljPNuJzq/GXEL1TqJTK0syJMPbJM+5zrBuTtJ0ByVNXwmbSNOfObXb3DqHVsk/q57/
	6p8XRKO9YBiPMuYWRymB890z6g8RbeY0vzxvf3OAsMQi4rMivehskKK1OYCK3PhSg1sa3ZrtAMvd8
	D1UDVgZXgxZTAH290Bn1cseF7nhREbIOMrTMIok2kv0zUu9Tb0t72m517z6r1yyActOXtHZR54l3u
	FWLN5MLnQogSIlcQ78UadF0bw1B7YyXDB35AVjaQxJxqBkbowZ5BaRtDltd+qfx/xPf52euSbmO/p
	ekWD8/1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xachB-00000006ii4-2lQA;
	Mon, 07 Dec 2026 17:40:13 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xach9-00000006ih9-3SYF;
	Mon, 07 Dec 2026 17:40:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 90358405EF;
	Mon,  7 Dec 2026 17:40:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F8891F00A04;
	Mon,  7 Dec 2026 17:40:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665211;
	bh=91GQQQqW8jr9YYfHvFkMRD5WQ9t5AJu3OSRqPCmUMao=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=l6KZkXqQUukmr9ANDmNAIlzkiF4nMZH98TsK2ewpci2q9/Tqm1jdwzQs/lCn4e6l8
	 px4Cb3X/gFw2pjN1gXcJ/FCYV50eX/hrd6nhcbcb9VoYulQKCVATgtk11IGnhQEbUF
	 pWxyH/QGuvJpdxK8Vofiegj/wtADcXNXyeFB8QEeeUpPPvWIxbcRdJiT3IPksKH3+H
	 WN69USdGy1JKDTTnqFKzhCu3OjOBWF1qnC5CNacziJgL45NL6vOye4rJB+rSmqMdub
	 3AXYA/4iMc+hznUrURPdmLaRwZV72OX++XE2zcbNj8ceXlqQvJL5Ki0hllJEq6nb4k
	 g6qNtG5BhbQIg==
Date: Mon, 7 Dec 2026 11:40:09 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Roman Vivchar <rva333@protonmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	linux-arm-kernel@lists.infradead.org,
	Jiri Slaby <jirislaby@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org,
	Radu Rendec <radu@rendec.net>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-mediatek@lists.infradead.org, linux-serial@vger.kernel.org,
	Thomas Gleixner <tglx@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sean Wang <sean.wang@mediatek.com>, linux-kernel@vger.kernel.org,
	Guenter Roeck <linux@roeck-us.net>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Re: [PATCH 4/8] dt-bindings: timer: mediatek,timer: add mt6768
Message-ID: <179666520911.1401385.4472249532053976530.robh@kernel.org>
References: <20261126-6768-init-v1-0-abc364a2447e@protonmail.com>
 <20261126-6768-init-v1-4-abc364a2447e@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126-6768-init-v1-4-abc364a2447e@protonmail.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 26 Nov 2026 14:39:57 +0200, Roman Vivchar wrote:
> Add a compatible string for the mt6768 systimer that is compatible with
> the mt6765.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> ---
>  Documentation/devicetree/bindings/timer/mediatek,timer.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


