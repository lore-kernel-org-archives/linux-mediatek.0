Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B17C8606A33B
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 03:56:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CAuQWXJz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nZzt/stp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CMnwu4/qznd6hbjBvQRmfsqvaUJNJB4ojl0a0iITXng=; b=CAuQWXJzdF04MT
	rE8Fr4QGvLcqCc0luj6TFeyS5MM0X1tQrswo93KAojanxptigMaPr62E445OC/f7o5Yajc3muqxja
	BWuTWaV9bNguAeL0IRgAXUwWNqhEX5zBAP/TgPR+44HJOhlADOvgaC+LHeYyVGwRNT7qgTH3Ld+dr
	y1QAILPFy0IPUUbCgJ/EhqEGO8p+fOQcgWOR5N7+zmE1xiISuJ98qvKR2B5VwnyGK4aJVN8RqPPP3
	uDEs7SdRnHHWltGppWXlNZYJhuuGYhZjcQFvMaxuruKSEi1xpv7sdObXNWufaVGeJS9xvZIIu3Udd
	4apzcOkkaBp8G6Gzh4NQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeP5E-0000000192y-0UsY;
	Fri, 18 Dec 2026 03:56:40 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeP5B-0000000192a-2yqn
	for linux-mediatek@lists.infradead.org;
	Fri, 18 Dec 2026 03:56:39 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-387609bc451so185603eec.1
        for <linux-mediatek@lists.infradead.org>; Thu, 17 Dec 2026 19:56:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797566197; x=1798170997; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CMnwu4/qznd6hbjBvQRmfsqvaUJNJB4ojl0a0iITXng=;
        b=nZzt/stppUrj7K1Xz6IcXN2dbgK42tfiOaNK1yVZJMEtg1834MaCyJ9ArU1yEgKflY
         cGJ7ZnHg2JUctAMwWLCbuKuxTlHxrZXQNPArL8IRRLVuIr2/qrpKhRncWqXAoQOse9mx
         mkPeJyomnC8SQnVo09qjWrzJomBEM1KtCuj3EjNsrALlR7eXMQq6SF+rnnA123KZq21N
         LbtN1coQlUYYOtV705QJotckEDxLuSNUfLBymj0NYDGnofDboG68at8MBp1imY79Ai2A
         xUU4kUXt76FbuV+URn/WXVlgdr9yX/KT9zPzvydzzyJFMPwcg0HoVbg2Jm9hfsUFruD2
         3X1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566197; x=1798170997;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CMnwu4/qznd6hbjBvQRmfsqvaUJNJB4ojl0a0iITXng=;
        b=HeRst2LTFW5Sliai74OV83TPlajtIOLid/FBcv/1ZfQrWQmnG+NNogSfiZvlOm5oO4
         7cYOMy6hPJK8hExCCpDOUkYJ7ajeLjWaf5vgenzX1+tlunrG+1mRWSfpDPgNjfRT9VNe
         veDw3hpQ7xjo8Q2AWJ1w2/UfAHh1J/Q4ZY+0Tmn7aRNvCUQparYf4ZUldy4JOQaE95HD
         opd5gZHPWJ3XLUZLLfnY6aiWpf+HqKM9WrQnqjJjeM8H75efOj/rR9O/Atfntj6JkwM4
         Gj1l4N8VAxvM2lGVePbgAJQfVpRd31fgrdg6jbHyzDxlhBPGwPRrarN27RWbMbTkz4nD
         JBsg==
X-Forwarded-Encrypted: i=1; AL+hErHWTWlvipLS7kJz8WTdCTwyK/BHGsNeuKZz05XAaaS8Oto01BSPmmoDRQ/yhcGWpe1IvuvBSN9OJQVQ8dud3g==@lists.infradead.org
X-Gm-Message-State: AB4q+uEWzyTevmspKC4nDRDiIgCcf4HaG4F59/0sPiqmaKj1+nVq470h
	lPrOzYyfU+1ZxTTTPuEKIP1kDzPT9t6rNf5D6orhfO23brc3r/dJgsY4
X-Gm-Gg: AZFdTZdDxsB9Q4UPg6gBwZ6s5HUKC9T3Xh4PEzEWIbsSlj+zT8IGJk1o1tO/OzTaLMz
	cvp/DxMXy55dqQm59LsANxz2PbZd/HS5fme9o4UbVkIWRoQUJVNBAbHZOTfzCTvjrSiqUNAOH6k
	9C1aAWeDG0QZFWXLN1C0VhTQBSxjzG1Djde40s+Merr+Q4f6L6EdG3V6+dIBQczjYESuOfY4uu6
	mw9ifbYYhsNommnzWRkfPXEcZKvhrF8Nh7IZ+wmrKCqNDtkSgGotf1Cj0NSUDwE9gRqMzMfAeat
	lZ1nhO88Wt53JBxRWOWcWX3wGPIBuMMFqR/lIknj9xk0Nh4JA1HQrcEmwREXPAUiQ/ywITNgmn4
	ds/unADq0xJ/GuDlsyVkvqWrRvO5MafE0bGYmTikLMF1DwQ7363kY4wIU8wgcH2x3ZWXTYD55mn
	2cW4MUxPJhflUdSqfcUxdvWW5eufL070NUgH6iFkg654MNLCncX+7P6rPiUUBwvTxIUQ6rLkRi2
	du9Jgb5ctr0m8JZm7XYaqjqVXcJcTx1Y6kYccpiZ5WSyy+whwK+In7cyooaHTDiERvA22EVHk/w
	PUn3LYCKo4acivPXo/kB58Shz8EUypu0V45MXwc6X3HTGXnuJjdjw0pUaNHYfwgKoQN04K8x90i
	c
X-Received: by 2002:a05:7300:501:b0:38a:4653:4fd6 with SMTP id 5a478bee46e88-38a7267d048mr6400903eec.15.1797566196621;
        Thu, 17 Dec 2026 19:56:36 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a7cb3c919sm4760443eec.6.2026.12.17.19.56.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:56:36 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Zhi-Jun You <hujy652@gmail.com>
Cc: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	Yanghan Ye <yyh94306@gmail.com>
Subject: Re: [PATCH wireless-next v2] wifi: mt76: npu: mix NPU flow hash for RPS and gate on NPU RX queues
Date: Thu, 17 Dec 2026 19:56:31 -0800
Message-ID: <20261218035631.2726025-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAHGaMk884gq8fJnHxZJxTk_h+A=cHuTQ=5AoMp5ZtSukhqJA+g@mail.gmail.com>
References: <CAHGaMk884gq8fJnHxZJxTk_h+A=cHuTQ=5AoMp5ZtSukhqJA+g@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_195637_754383_4455566D 
X-CRM114-Status: UNSURE (   5.68  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Moving the queue check inside mt76_npu_check_ppe() (with
mt76_npu_device_active() checked first) makes sense from an API
consistency and maintainability perspective. However, I just noticed
Felix already applied v1 in nbd168/wireless (mt76 branch, commit
4113079e9810), so v2 should be dropped.

Keeping the inline mt76_queue_is_npu_rx() check at the call site also
avoids the cross-module call into mt76_npu_check_ppe() for non-NPU RX
queues. If you or Felix still prefer moving it inside mt76_npu_check_ppe(),
I can send a small follow-up patch on top of 4113079e9810.

