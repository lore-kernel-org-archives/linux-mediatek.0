Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02370606A330
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 16:06:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Yl6L3OtE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g6tQ59uW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kV2xq9HlDqPyGz4KVzb7HyIdMGJ0gePBBZB4Yw+CUBM=; b=Yl6L3OtEZJuEmBP/kb0AgKQ/s9
	9zSrld68XEoS5FqC63qbjOcZZIaN/ozqYfHTKzxrfHzwbZYqIW+xryDPRtOW7BzXtgYLInQsAzCTP
	Ki/xLEO/DwoeexO/abfSlp4ogc+F1/GVIRW59S2U/FquGdbHjz22WiSpy3/nf2d+PR2PM+zx1lwfr
	RJeKZ7hJSZ4j3p9zeWW4Na+8M9BnIlJ8zf1J1cuiwXKayR/WOCyv0JszJHmbsNi0uiJB8oprfQGx6
	pFAeynZlChUa8ZKsqqY46Uq1JRKBF47tk2/1wvk8GFqxrhgz2hId3WpflABdfVj/5+tO8EFCsb05T
	taFHem3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabEA-00000006Ldn-359X;
	Mon, 07 Dec 2026 16:06:10 +0000
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabE8-00000006LdI-3KrX
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 16:06:09 +0000
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso732225b3a.2
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 08:06:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796659568; x=1797264368; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kV2xq9HlDqPyGz4KVzb7HyIdMGJ0gePBBZB4Yw+CUBM=;
        b=g6tQ59uWCql76JrzufVfH4CpG6zG7Gi+Rcp3mtvxzh+eCtJJh4os4JVZWuw+1nWnv0
         SV9/ck6/z2iZG5i/rZhxtRohorc8rz0oC136GkqA7wjZIOf5bHxAN3VxoGRKps/gln9Z
         S6RTfNo/5qzVIaoSEFDnZS1rtLJEegAKM5GwWuWkuAAxhn1CJLLIQ7owlsJuK02AYGx6
         EJXYLXEOFyWDLyUBayh1cnHRnbI8/jN+/RoK3G88YWzq3OcxLVkO0jwwuLasGrZLviR3
         6CevGGVd0IBGbjKMQeegeZSdlYsfldvlAwE3OT4N0qzCrflSfZCgOJFM+s/Hvw3SLIHZ
         OQ4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659568; x=1797264368;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kV2xq9HlDqPyGz4KVzb7HyIdMGJ0gePBBZB4Yw+CUBM=;
        b=DmTecrWkLX7y6RXuIJrE7TqsujRI+dJ5+GbC41e3EnMFD4ioxPO/UnaH6IYvCKqJNi
         BpC4UlgsYWR2w1/SPK93zig7N7Xr2eoslPMK5LuLW4yc/yW33L50NgoW+fxDdlQjoEnp
         v+QQgNguR/ZwxLmHChZ4+9E092vaRjU9lfFaXvjeL0iUezrE4xrWgG0bGtjfzkD1N3k3
         lpDUEQcW34r9TtVuhsq+9WhjY1EW+D6FjZ/0opi6HWkVJ6fBkW6wIlCotJvrrIB4ArzP
         WBjUd2CZCXi8ET9ZIvLjwUWqPDJu+DDbTQx7poFUPGvxdMiv5Eo/bO11oqosaYKJb8z7
         HLUg==
X-Forwarded-Encrypted: i=1; AL+hErH2Du2uU6GDiSRvSbzuSB+of37ZKpKZPXZuGvVUxkjXxvfUiuOlxMhWHLIYyxeTCr2UPbb8uKG0wXzy2K9SiA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHufu3AA3VtedmtadEpkn81gAt1Had6xM4BkCByocnuSDXCcVYf
	LTleGwly3eUYfkiBdB+918iFDDAlis6NriBojCMH2mmQzz2KDaIbMXMcWZMsA++k
X-Gm-Gg: AZFdTZevlz7GtL8/T/CnbvEDdbH4wywsLCx1f3QBka+//anj6OJaf9Az0lnOcH4+UC8
	QDLvMkUYdkvzszEbCRj76z4EjEeK+6VjeEPY2fYzE+lielD9IzakvQTN5Hz/5VyRrpJcGjR+pzo
	QO6VjB3jdoa/jABDSV8yDXGOYWR/cOOJ8+LZNNgkS2xfCo6NNkiM/QjQwz/+3x8lAxIuO/o0xh4
	y4LhAEzfoiuffwmOEbgCV9SPplHX4wzNhBpZuKW5pZdsPCenUAoN7h9vvSiRHCm6qksw77z8WPl
	byJiwkDCYP+U7ouzGz2TzEqSFz4hvt99CRZrsDfkqkApzRlWo4574gfTfK2rXZ6y0OlkD700Il5
	EBdKyAK4cZfkEKnkHym026GnGD5fGGkIgPSgC6w0olv5irjZscdhUWDMPz6P45kWpKNtsmGNBTA
	JX2EEMg46xb9cvaRtaVZbEy44YVES2+zbNYwF0vXLCv8YDDhQJLI11W7NTEZJ6RahBUjc8c8jrE
	THkuANQ5SBu3X9HCiBsY9pduOsDsLlBB5PI06UMd8en8fXtB2zuJa/u0fH2FRxxzFgG+DMYkYDO
	z2sqc3LK4gRUlFb+k17oqeXFBq5Dv+2557YN4uJKnwGNBqVT7+0cF5qkZVp6BQ==
X-Received: by 2002:a17:90b:240f:b0:3b7:e5d3:2f29 with SMTP id 98e67ed59e1d1-3b7e5d32f92mr3327231a91.58.1796659567758;
        Mon, 07 Dec 2026 08:06:07 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d78d88sm23690552a91.13.2026.12.07.08.06.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:06:07 -0800 (PST)
From: Alex Guo <alexguo1023@gmail.com>
To: netdev@vger.kernel.org
Cc: daniel@makrotopia.org, linux-kernel@vger.kernel.org,
 linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net] net: ethernet: mtk_eth_soc: Free netdevs when
 mtk_add_mac() fails
Date: Mon, 07 Dec 2026 16:06:01 +0000
Message-ID: <179665956113.1196053.16009413582624870659@gmail.com>
In-Reply-To: <179665778498.1183099.8246812044237467973@gmail.com>
References: <179665778498.1183099.8246812044237467973@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_080608_844938_7234C5FF 
X-CRM114-Status: UNSURE (   9.12  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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

Hi,

(Resending to the lists as plain text; my earlier reply was rejected
by the lists for containing HTML. Sorry for the noise.)

Some missing information for reviewers:

- How it was found: by an LLM-based static analysis tool that starts
  from existing bug fixes and looks for other code with a similar bug
  pattern. The report was then confirmed by reading the code: in
  mtk_add_mac() the -EPROBE_DEFER return from of_get_ethdev_address()
  skips the free_netdev label, and mtk_probe() jumps to err_deinit_hw,
  below err_free_dev, so the netdevs (and the notifiers) of the MACs
  added before are not released.

- Whether it was triggered: no, it has not been reproduced at runtime.
  The report is based on code inspection only.

- Testing: compile-tested only (x86_64 allmodconfig). It was not tested
  on real hardware.

Also adding Daniel Golle, the author of the commit in the Fixes tag,
who I missed on the original submission.

Thanks,
Alex

