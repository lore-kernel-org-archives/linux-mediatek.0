Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5044B606A685
	for <linux-mediatek@archiver.kernel.org>; Sat,  2 Jan 2027 10:07:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wg4qCZHx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZfBwqlb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+MDgbZPyecOgKCmXUd3Kpi80/4BKnl7q4rHbgI9P0+Q=; b=wg4qCZHxfhvKwneJsP9usrV3MV
	zTuJJ6pGWDHrkyw8/FT4QmHfy9Yr5CEKImMa6UoEWASN9TJiX3G90ROvtmdtLbQJ6eRV5nh5k5z6U
	0B86x9hyA0kOjRy8B2RZ8b69uIOyx259Nbxjsn3yEfptzot3NtYH9HuF+OZWCaJRJv80P7G4PCm33
	m+G6j1gGo/3JFIfOwh+yXJXngpokCo+TIGSmQ1oOlqHpTbD6FvEtN6tZy4+ND/BgP1bQhw9EL4+q1
	ph+Huuyt9aAw5YsR+9PGMYnJqd73NBV6AOw6mOLTUKn/XQJb/wR/ckZK55RmEvWSQNTxvNqj1zXsb
	G9KVsGJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjw16-00000002L48-09M5;
	Sat, 02 Jan 2027 10:07:16 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjw14-00000002L3e-2e9C;
	Sat, 02 Jan 2027 10:07:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 257D941A84;
	Sat,  2 Jan 2027 10:07:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC8D21F000C4;
	Sat,  2 Jan 2027 10:07:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798884434;
	bh=+MDgbZPyecOgKCmXUd3Kpi80/4BKnl7q4rHbgI9P0+Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FZfBwqlbxbf3eq/GvUf39WPpv2qOZB0HA++PRD6hcZSIn9v1BGdXwTbJbiFW+TGag
	 ROtVC2eKCpYCwSE0MRzmR+FjGjo7MPgvhXHJ0IIV9e2kLbpjb1OdLSGb0N7nc0R5z1
	 hltCHP6xosE2ZsMqZjqmc3sCM7edw8OLDDS+4RCVmRRVPpfwq4nAWJV3ttgTq0tCnl
	 2XwGD915PmbYd5xIL+zuofVZVkGJ+gGqSQHr8YaG2qM09FYy8VgebRxCkyUE3MtQSV
	 hUszlpQX1NOJq0IRhJe1bVWonwifewE0lj4BDjEtJfqKW1AZPImoKklE+oHztQKRhw
	 PFwSMp9oWCv9g==
Date: Sat, 2 Jan 2027 11:07:09 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Conor Dooley <conor+dt@kernel.org>, 
	Igor Belwon <igor.belwon@mentallysanemainliners.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	linux-serial@vger.kernel.org
Subject: Re: [PATCH 2/6] dt-bindings: serial: mediatek: Add MT6878 UART
Message-ID: <20270102-maroon-uakari-of-wholeness-beafe2@quoll>
References: <20261231-mt6878-initial-v1-0-6f23e4566dd1@erikinkinen.fi>
 <20261231-mt6878-initial-v1-2-6f23e4566dd1@erikinkinen.fi>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261231-mt6878-initial-v1-2-6f23e4566dd1@erikinkinen.fi>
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

On Fri, Jan 01, 2027 at 01:55:45AM +0200, Erik Inkinen wrote:
> Document the MT6878 UART with the MT6577 fallback so the existing 8250
> driver can handle its baud rate generator and register layout.

Please organize your work in proper patchsets targetting same
subsystems. I just went through one set combining multiple different
subsystems at once and then I found you IMMEDIATELY sent another such.

Not reviewing anything here, combine patches and/or organize them
properly.

Best regards,
Krzysztof


