Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C42C606A31D
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 08:29:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UawWxPCb;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IKgQneeo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=V5azB6yogHg/Jl9UPExtj/9yQaHBJxVUV6vA8hv8EXk=; b=UawWxPCbKm6vWX
	w5QPKL+bJZdkpQv2FD7F/Su2PjWSX9A5yf2XiymfXT8VaYvkBThR0llJY4b2JtLY9foAZbcVqw6qn
	PChnsZOgdcQzXt+ARpos6NB66ZgbuqQnH/gdu5Y4eXmgvmLJertB+OgAfzT2XKA+63KQcNrzeTu17
	G9yf156zD/USfAHw/P2lTbc1RMPa7pwyVWqhiP4pda5C2CZmWcU0h4pCPr3NjpH3aZy/hNUNxPN+l
	W/zD1W6vlobfzhghUkip2eQvxvYIqGbSE5RtvYO6rTT/ludBCJKN2XXnJYE3RlloPpah3md/mMuET
	1tM5nNVD96zcSuD70mrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe6ra-0000000G3xb-1UJa;
	Thu, 17 Dec 2026 08:29:22 +0000
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe6rX-0000000G3wO-3J3Y
	for linux-mediatek@lists.infradead.org;
	Thu, 17 Dec 2026 08:29:20 +0000
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-38a3a7cb097so760285eec.0
        for <linux-mediatek@lists.infradead.org>; Thu, 17 Dec 2026 00:29:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496159; x=1798100959; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V5azB6yogHg/Jl9UPExtj/9yQaHBJxVUV6vA8hv8EXk=;
        b=IKgQneeoZELQBkMIhknjccBwvmHNUpN1KKSX0eU8QAcSFY0XQfdKour6wiNCfQ3L2M
         Vkm1IQkhRAcs3bCLaFiGNMl/A3SOyOrFv8C5yj4ygAp2NjIsUXLAPqAz6Lbd3ICgPhxz
         DwpYDuiwiQw2pcC6oz7AbBKrrlsFwU//rN2UgfZUoYAxi2vWXySjLfr+bdp0D8r5kK1H
         17snapfhKlujf386CQrHHhMCl/Gh+zjffExbvomh3HGmboNY+q2ljYkHd+1/phvb6gH5
         HQiaryMkgpMAEb7CMPuiITAxKjx7TyMFZdMJJkkTSJkzSh7w4oO3GOZoWwvYci3FZhtv
         xFTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496159; x=1798100959;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V5azB6yogHg/Jl9UPExtj/9yQaHBJxVUV6vA8hv8EXk=;
        b=Aw2tDrfl2UjkSAi0Qk1mDYdIP5L2PMFgMaBoGGGMcW4bnI1sc9VKk6RwzOnS/ie7rQ
         SY07X1fCRJCgcHUeZEQ0P1ydmvggYRCZlGzsstBJ2bXeTtZVjRIlU1lO5dIr5KGuikSa
         iqZ9VXbVcMz4FVsdEmS+pBWcYKX6pBGycYJrFD4JMZk8HT8b9pP5jDuIs4L6bZgdPmog
         5gFI9RHRZick12lttlWrjpYoM8yktZ/pz3Havx3FOyP6FY+quH8RRDiGzOeY8Iaqc92j
         lORed6kPsAHMwMOXgwea5Y2vX7xTr3BMA3BEAGG+3BOV7Ruu/NdfXJMhirlVtYzYMO1e
         fDLA==
X-Forwarded-Encrypted: i=1; AL+hErFFdpcs47ZpdPiaJO8Ft2Abzd4L0lQQAhE+A++m1Tb2NIcuwAsMDl6MYzmlfH9l0/FiBfnK7X1YCF+0KYIoUA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFSrwNqULE/mrjEDn7w/fK9/7TkZ3HN1ZzYXO68v3+7/SLZi0KT
	W0d1yMWmzpJKVGj4kQul/fVyk/CRNWeiUOi8ACLCFycf60sar6iUP5JQ
X-Gm-Gg: AZFdTZfJ30domv4cxYX+ZKl39uWDneLbCylEMl6W7wrInIJgyIbxqWPKDSNhoKKlcYi
	XtOFsK5uiluPfKS08nIv7b34D9MRKRN76LAV7IpJb5aqqYR7HWyp/FnpHZtqozyvhVNlmkBgNpG
	1ozgHqPh5z7Jkd+Ll4xmw1mut5p0ZG2bEh+1LBL5D6wgL4bOc31pTM9cX1O6no/R4MGyTC+5rl/
	Zn1GHp+STOI33R5vCntxXO7wxLQtXsV1y+utg7BiMNolZ//wZRtpYgPgTzuD+EkhCjkCJ7T/pVv
	UXJ9G3eEa45y0RoDzD7Co0CK/0X69wiByC/e6A9CCe8BZCdWFj14Q/PvXojRNBLX4DD+C+n+C9s
	bRV+BV2XR8dNwCLJ27Y0Bv6lTQPLVCcD83vqCLMIgpgxIjR0cwl6VB6ahgDrU7cUGsCBLxsWyi5
	NkuyGvEP6RcKgpCLF73Zl6XOmhvTHrzd2P/A5RfVLhC9V1lIX0WsD2fdggSCKDVEdL5x24ztEbz
	Fh8ouXgVT5hhtTK3HgPy2TQc/l7ZyfrbQq2y0zbiFROkdGuSa7cIYbLqO5x3yCg2JiYzk5CswOe
	claq6GHIDnde7Hz4tIgJxZ5mi7MOWknNAu5/L6Gnvn9MxsQr7D68Dlt1
X-Received: by 2002:a05:7300:2146:b0:386:c5b8:960b with SMTP id 5a478bee46e88-38a72651002mr1404312eec.17.1797496158536;
        Thu, 17 Dec 2026 00:29:18 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm20715632eec.8.2026.12.17.00.29.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:29:17 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Zhi-Jun You <hujy652@gmail.com>
Cc: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH wireless-next] wifi: mt76: npu: mix NPU flow hash for RPS and gate on NPU RX queues
Date: Thu, 17 Dec 2026 00:29:11 -0800
Message-ID: <20261217082911.738777-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179725118007.1868.2352158413102084736.b4-review@b4>
References: <179725118007.1868.2352158413102084736.b4-review@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_002919_824391_FC52EB78 
X-CRM114-Status: UNSURE (   5.71  )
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

On Mon, Dec 14, 2026 at 12:26:20PM +0000, Zhi-Jun You wrote:
> Can you put this inside mt76_npu_check_ppe?
> Both wed_check_ppe have the rx queue check inside the function.

Sure, I'll pass the RX queue to mt76_npu_check_ppe() and move the
check inside the function in v2 to match the WED helpers.

