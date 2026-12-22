Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D7CC606A6AE
	for <linux-mediatek@archiver.kernel.org>; Tue, 22 Dec 2026 04:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kfxXt0SH;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bt11EJrV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qf+g3tYEBfpNPCaCbGdkfJGJ2Oyj1DOt91YJS7CeF7o=; b=kfxXt0SHUGMU72wTJpvHvUUay0
	olZPOW5zVJG+TozVFiSfq7j2bWzgrctPI2Nv1joA0MRbX+JL4IYTDirtXJUb/9/M8IY4I3nHIHmxq
	rwQSmBFnhna1F1S8Uv39svWP28j9Y5mvP6vaCzFuxQ2txE+iCxkn2QpKphsLShx2JCN/VxLqlVcHh
	Bop1GhD4TB+lgoW5COlTkc0LwNO9R9f79lc2y62HPoF3CrMo6lOqCDGMqB7HsAHS6rFPr/QfzWi5A
	y8wZlyNvyNPzz7Rjnfku20UEC3jPNGRqqly70qM61BWEiimXeGbkIAwE7pulzX2pONeSRWQyScLsC
	/gtchWHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrCl-00000009e02-183l;
	Tue, 22 Dec 2026 04:10:27 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrCi-00000009dzL-2l0C
	for linux-mediatek@lists.infradead.org;
	Tue, 22 Dec 2026 04:10:25 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-38aa699ce1cso763391eec.1
        for <linux-mediatek@lists.infradead.org>; Mon, 21 Dec 2026 20:10:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797912624; x=1798517424; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qf+g3tYEBfpNPCaCbGdkfJGJ2Oyj1DOt91YJS7CeF7o=;
        b=bt11EJrVdXsQmO3Q75z4wkI0XHM46iYYuGhKIO/hjEMIYwklK+6oN+D8VwRnKaEtcZ
         p5lr1VgOaLUtXkcZGtyTNMjc9UOrmhh32IU2aQWT+BzFTP0skHIMkJzAwKJ4CHQgD82m
         I8WWAvQkv1c8ZVXyLiXBfHVqNqt5LzPnhf6A6S5yXkar9RTXBcrTbmDCAWQtCAS8QdDR
         NBQMuMj5l5GHv9ubDiI7j6y4HdwL7SxwNKSMDXMZVUrIXdfiyze0M/8MlpgV/LZTZAkk
         r3qyCnp2SW0+Z9wnAR9ENkbKYNkFWSpNAWFNbnm860lb6SLZ0/MQa8VdU4dwGGmm3YbB
         p9jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797912624; x=1798517424;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qf+g3tYEBfpNPCaCbGdkfJGJ2Oyj1DOt91YJS7CeF7o=;
        b=U0SD4KKA7IPVJuIKBnJJ6QhQRlDPejMAjCeUlRc0DvMoDxJwX0+eschw1fCjy+We0/
         oy/L7S54qlg6YH0jFxaVOhbRDO1zzsP0tRpJMnaNGxQVdCGl8fLahoB1N5mHFVtbwlwZ
         YhIXZgZDeAkHUIFg56ZUI7vLN6U/pxRLpMNXqa/Tc5RW1RhIuKYT88dFfqqAmZ2DYRg7
         gx5SyZF1p5IhllGIbQ4fq+MkiMZyuPwenPUPj7Ejfq16a3qP8K+mtB8bg9kGQg/Dnd+4
         00p5pBL3p3UT/grQv3oDx/bmDlNN9/AjdQhUIQNZ6S7t+4eXRkp43JsW0xl+oCUThhCV
         wyhA==
X-Forwarded-Encrypted: i=1; AL+hErFJysTaCeJV0df7P31Ma4Uo9AwnQBkjus1nOmECLkmHiq/l7NhDgvwNfjr1OmXVo4tkTDkmWiSmYqHLL6xCpg==@lists.infradead.org
X-Gm-Message-State: AB4q+uH3Ju4m1aw7yc16X/gjYR1yPz59Qr1Z6ql7+U83Wd3HAO3WZY8U
	51mpE2YmTR2kKX3i99B+ruVmvPRzSHQSA3DcT1XWIlAqv8Nuc5CZMgN9up2kU0X03CE=
X-Gm-Gg: AZFdTZdGFIxycwFnGavufb0iyqv8BbEcpWqJNFwJyAAensjX6J+527NyKT7o6rpDW7u
	uB2VlgpD0AbLC0Rw6qFJVXW5TNKqT0ExFMvXgsqPGaBVKmeT0EtFJNHd0GcC5E5vo1zbUFswif+
	vU+fv012/lOs8DizRIvwENWmXRazvKcmCFSF8S+6MqOn3dg9qssHs1bJHqKx7LfbshnNsKxGl6B
	wvgOvU2sVWZr6AOWm/7UMiYWQIgQHY9z/0K8rcz32OE0nd4R7dE3D4B6tZydVQnw4TLnSl7mQuD
	m7JmDkgQN898OclEM9qFxcRa8FxgnqfoAxiJ8r2zXqZy4VHtSy90blXm2hxS1wIsiwu9rAZ+LCa
	c8AxFBs1zBCJMiuOEFrx9ytUtH0U26RLrSsOZzUwchsLAQRqvViphZO/FThMcZh2pv427oNFdGG
	HQcrgQnebtoeMtUCDMHgxK7xDPmHCJBZCUeqbTFrwSxuMg/TxPf50bG3ciW+o3s3vPYpnxdbcQA
	fooMM9z0uQdfralTmj/C3rQLRaHplILBkYgKYCi35q4HF+KeeFszsU2iatKSEwNFgkL6nYGQ03U
	5d6HIm+C7YY7SpXukAQ2bJBKm0SuqYb99AFOLCPANtgBlntpahs=
X-Received: by 2002:a05:7301:3f18:b0:38a:532d:86ac with SMTP id 5a478bee46e88-38b181e6bfdmr1295503eec.1.1797912623450;
        Mon, 21 Dec 2026 20:10:23 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337b35sm31927476eec.12.2026.12.21.20.10.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 20:10:22 -0800 (PST)
Date: Tue, 22 Dec 2026 09:40:19 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: emcp@enser.io, "Rafael J. Wysocki" <rafael@kernel.org>,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Matthias Brugger <matthias.bgg@gmail.com>, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] cpufreq: mediatek: disable OPPs above the SoC's Vproc
 limit
Message-ID: <ayn4K86UWi0lwbuk@vireshk-B250M-D3H>
References: <20261221-b4-mtk-cpufreq-opp-limit-v1-1-8df5e4db29bf@enser.io>
 <356b7373-61ea-4a96-999d-6b0224f8516f@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <356b7373-61ea-4a96-999d-6b0224f8516f@collabora.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_201024_707702_54DE111A 
X-CRM114-Status: GOOD (  10.96  )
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 21-12-26, 11:37, AngeloGioacchino Del Regno wrote:
> I have some doubts, because you're talking about something that is not upstream,
> and that needs a wrong devicetree in order to actually crash the system... this
> looks like being defensive programming and nothing else, and this is really then
> a nested loop that goers through all OPPs for each CPU...
> 
> I'm a bit undecided honestly, but still...

The problem doesn't exist in upstream and we shouldn't be trying to fix it here.

-- 
viresh

