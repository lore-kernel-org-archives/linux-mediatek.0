Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CE45606A31A
	for <linux-mediatek@archiver.kernel.org>; Sat, 12 Dec 2026 01:04:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tKGCzyHC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o1n3gkCO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Date:Content-Type
	:References:In-Reply-To:Subject:Cc:To:From:Reply-To:MIME-Version:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=C7tAGgDTamJyOo0VCTiRo9uWYSmgakwiq+OtAWg1dCo=; b=tKGCzyHCI5o/fxXEKz4pNhJT4b
	Zkk9ssx7eU1mBdq1UVWw74Uwscp54zw6b8xjN21F7FV+s4mnhWpQ2V+VTc2gUAFQWwHbEM1zxQo61
	tWcCswStcL6zAjtKvSrQRFwgDz6vVpGmklfHeOT7jlLont3kDbbTJhIHfbbZhPF+jetYzp9M5cvN8
	Q7l+XqJdD6au1SobqG2wKXR10P3J4DgXoxOU9cUd/kkhIAC0SCnkfKTuNTLtNRDYH6K/D9Cp6wN3n
	ziVWVfcEef5YbLDsymm/9ShkkanlLORvS9LqEonnJeNHFfB1ER+0vPD8Sb56qm+ZgmlvXvQfeTvdc
	1hRA0r7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcBX1-00000002HMB-1zU4;
	Sat, 12 Dec 2026 01:04:11 +0000
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcBWy-00000002HKe-2PJj
	for linux-mediatek@lists.infradead.org;
	Sat, 12 Dec 2026 01:04:10 +0000
Received: by mail-pg1-x530.google.com with SMTP id 41be03b00d2f7-ce150734d53so811906a12.0
        for <linux-mediatek@lists.infradead.org>; Fri, 11 Dec 2026 17:04:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797037447; x=1797642247; darn=lists.infradead.org;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C7tAGgDTamJyOo0VCTiRo9uWYSmgakwiq+OtAWg1dCo=;
        b=o1n3gkCOdRCs9mBWRncmux3vtUjwcW5jUfty4/iA+IC1aIyl/Z5dJp7utx3GFyySxQ
         Bck4IZxvOu7gijMeIkoiWdopK+ZBkJfjlLqveewrR9Zk067q24VTTrUHhDWw8WRkuUhm
         v1BaAnn15WZfGP54nU/DTvrvRW3UdfHkcOKIDF3ugUZJw3Red8UmqYgk8sQc5ZTk2U19
         xNisvg70ok0m1QMfS1pxSTd6z9crOImGzC3ejvG5ZbQt6zT+u+1Cfv2p0rwFOuDQTek3
         IdHDcIvcTB9c6WqcVcMA21PVjlTx2gD2aL1jtLK7j097aUWmcngZF3hYZU99HYMfuz34
         ZU6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037447; x=1797642247;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=C7tAGgDTamJyOo0VCTiRo9uWYSmgakwiq+OtAWg1dCo=;
        b=dehLO62ZkIvPCTinXmxthqijLuNCJl87hYR6ljb1nT9a7TzA8cakKTI4Y9XTHAsFFb
         /ORWZNc5qlks5NWClX5852q2ykf+xvtvg68SkhtvTHUNAzs1wIJQH9w3JqhFlNOsPiz1
         FR/uWfaTaJjv8GWd2s8IA3qL1ZRh/zL1l43iA9apWIEycE/HTwKYJfKd+aImPuWynYvY
         ktDpG54JxuwAICDkwRWQS5scrKMMUdWi6xR/eK5GdoVW9yAtZ4tb9xaOdFAh8lPYDMVg
         Yh4lYvenc/UQ1yuibLUswWYI5GFEjJUb7Hul1KdZFGkfyiCeU0beI10AW42DVWqpNhwW
         XGzQ==
X-Forwarded-Encrypted: i=1; AL+hErGcS6kUi7ZbaicQRrpoIKOHVbZHPcAcjXyA5kjB4cC2thpfDACpyhVXaMR1mnIC78xf6UA0i31RDNcgmCtI5Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uEpDyBaJUVLH7rXTkY6sKA+PfbdmoLAV3ZWcMdl6jJG4MdAsIKW
	gEpsH/h8RrS7lL2h8kc59c+xJGVaFI4kTkwctB2bEuKpPkDtK1aYb5/s
X-Gm-Gg: AZFdTZcmQbm1YjoP2GIptcZDlPIkJFCMNuTi/iDiAAWFDzHetf+rS6/oGkDljDli4D5
	QNfKa87l3oi9XbsB2yMYjH7wt2rWdNvvWX+jV6rYEk6DoKxI1IGdCrgaWJ1PLNJHcYgl8HuQcwz
	Ip6qyp+b4yvCTmKuz8U0JoAoWfi2ofBtK1Rv9VGxxpUQQthWveDTb6Y1ikCvsQ5+MywEEGHd6iW
	W63bTX5TKTEtUaII04mrc9Lq3pYNbaCHHdjtbroKGsG7H1MDWyaUvfAFv9D+L7RVqh6XS+uuc+c
	92vlf9pTA0vOIBBYWXAHSq3LQBM6Aff/tww2WTHeho32+Oymzom/wpFwMmuvbRY2xqIz/Bh4pmI
	LTD9L6oiK4zvCEPD8yeoh7DRDu9/Q7U339tV9p7BFe9TWWCK1A6G+10Qi+qhp6Mat/Q8hGF/hAU
	IAbebl4zooE03gQPCg05V6E+xOAx+GFRMoCRjk7tLzwbfDJD8GCQpQFJjhCGjiED3E5Yl8CZ0vm
	ZDwYRjKjtayzGg7ASGmJ5pBaLgvvUPeV0IpuV7meLBE3Pv7csFhPAb+86PriCblQFh7RcbYwezJ
	4HgGFOikLkjgseZuwgSWkPrMltgKG1X06dsCvccwDIdP7S+sOU87W2IyweYV1NyeyEQkUxq0f8d
	O2ZnA9xuM08gHRQPbLwYN9UeTd1Fk/6hyCn+qBBXV4U62QakX+TwiOboXPBK1
X-Received: by 2002:a17:90b:5690:b0:3b4:f457:9e5d with SMTP id 98e67ed59e1d1-3b8ba1c7373mr3917757a91.9.1797037446748;
        Fri, 11 Dec 2026 17:04:06 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([2400:2410:bf75:9000:f002:185f:e0ac:bf9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8cba1f340sm4460657a91.2.2026.12.11.17.04.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:04:06 -0800 (PST)
From: Ilia Snezhkov <iasnezhkov@gmail.com>
To: broonie@kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 leilk.liu@mediatek.com, me@adomerle.pw, Roman Vivchar <rva333@protonmail.com>,
 devicetree@vger.kernel.org, linux-spi@vger.kernel.org,
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] spi: dt-bindings: mediatek,spi-mt65xx: Add compatible
 for MT6789
In-Reply-To: <20261127030542.11696-1-iasnezhkov@gmail.com>
References: <20261127030542.11696-1-iasnezhkov@gmail.com>
 <20261201-futuristic-complex-koel-37ee1e@quoll> <7OBf8-EX63pSAPtqHY5XnBUbcG6tlajPzw45yI-jcCFLyElAXEW_Q_htwmvm3IEcsqPdThsKP3EabLGgsLIO88SSCwdDVxzrNPLLgB3F-Cc=@protonmail.com>
 <06979e95-93a6-41a9-b1e7-019fdb01d721@collabora.com>
Content-Type: text/plain; charset=utf-8
Date: Sat, 12 Dec 2026 10:04:00 +0900
Message-ID: <179703744063.99178.14380896636830179432@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_170408_626022_70BFDFC7 
X-CRM114-Status: UNSURE (   4.14  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Hi Mark,

Gentle ping on this v4 binding patch. It has collected Krzysztof's
Acked-by along with Reviewed-by tags from Roman and AngeloGioacchino.
Please let me know if anything else is needed for spi/for-next.

Best,
Ilia

