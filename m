Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01EEF606A68B
	for <linux-mediatek@archiver.kernel.org>; Sat,  2 Jan 2027 10:09:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=anKUnHYK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RC4GIlMX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fyhbVnED6vMRqVrDUOm47M4ZMVXQHUx1M7m3WJiFvGE=; b=anKUnHYK2PMOi2SlGiwt174jLn
	ORMxH0o93U6lq1Hr9uYe96hRtX/RdrJwpD9FivqlUuba3Z+fGxA3+WXPf1qURjWz/2lEB1OvdzLPk
	HffUmxrEOzY5SP/nKcqhy2K2aUUiK+ikHhRAEK8RMdrpKfLyd40bbEYDE7jGEHQPhpJmzgQ9swAEo
	tvWYWBGhAQOOg+8mYqxY7xs64U/39JUapNLQXkQxLih+un2qtpHlr19wpSwGMUu7b7fmvqaSmThox
	2602s9+nb3BbA8bDUueE39JwHi4WzZZ1A3YAgao+7Bbdf+XJC1n9ZMOqlmXyjTUen8aSg/TQ3Goi8
	ZtaLLCyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjw3V-00000002LNp-2zAb;
	Sat, 02 Jan 2027 10:09:45 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjw3U-00000002LNU-0ezk;
	Sat, 02 Jan 2027 10:09:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6D96D60D5D;
	Sat,  2 Jan 2027 10:09:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 245D51F000C4;
	Sat,  2 Jan 2027 10:09:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798884583;
	bh=fyhbVnED6vMRqVrDUOm47M4ZMVXQHUx1M7m3WJiFvGE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RC4GIlMXxR2flBeIn/uZzB35T4/wdGS5WqI4luI7xeY0/mwBr1vz5ITnTOq88oySC
	 4goiXMbOrxNJONf+Nii7W4YS60Y2FChLwgqtS1J+ijMxKEm9dyid/9FOSfm1L+p6vN
	 2Re6/CV7ISqzSkbuYJ+S/bF8hVeP2u8HkpGhLOvEsgFsMGXdxTt0dkg/+7ZoFu7+Dr
	 bsRhWL+q7PAvesz+8jt1s0NgonK9qmAx2E79CpSdiuEiKunEkGc3aRUwomCQbef7AJ
	 L/z+5enK+W2XqclHtBsX158XU2791EAzDkWudMKU4cBEXTbCzx4cf5HC2f9CqzcRmg
	 EuJdI+/tg0FQA==
Date: Sat, 2 Jan 2027 11:09:38 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, linux-serial@vger.kernel.org
Subject: Re: [PATCH 3/7] dt-bindings: serial: mediatek: Add MT6877 UART
Message-ID: <20270102-tangerine-scorpion-of-debate-b2ccda@quoll>
References: <20261231-mt6877-initial-v1-0-f92ca163cf21@erikinkinen.fi>
 <20261231-mt6877-initial-v1-3-f92ca163cf21@erikinkinen.fi>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261231-mt6877-initial-v1-3-f92ca163cf21@erikinkinen.fi>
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Jan 01, 2027 at 01:54:21AM +0200, Erik Inkinen wrote:
> Document the MT6877 UART with the MT6577 fallback so the existing 8250
> driver can handle its baud rate generator and register layout.
> 
> Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>

Send one patch, instead of four or five different patches for UART.

Best regards,
Krzysztof


