Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9010F606A321
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 14:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SBu003G/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AxA5PNF1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DVLUDdpIjCA+hW6qooQTKGaBbCKxDH41SXbOOf/o7Oo=; b=SBu003G/6XmJv+
	YPnWQM8nusnKqy45eDkY3mwKw1trtAeJevzJpEbxck3sUohzTpX/RvGDXTyKTcZheWczpzVRpLGA6
	PXOANY/w0DjURkzf6O2ynr8llo4rCH4UO3D70ks6/LY8tRLPQJ9R/X/in2QbxAwRWTX+AYGQjU5cP
	xcwYRAn+GKhbxwFJXcoCMx5NbWA83kk47BDwZTLIYCKSe7fG8IP37nRrnBVcymk3JrWOd+fbNkEbW
	iJmC/MDCqnplf8TYqAS1Hrli4M6mHSB4ZYOKIfSwKx9IdJrbfBBAGRpU9AB7c7gNoeW1F76/ooQBN
	H+UYn724wSjNhlQymuLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZYP-00000005xHE-1Oz9;
	Mon, 07 Dec 2026 14:18:57 +0000
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZYM-00000005xFL-2JYU
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 14:18:56 +0000
Received: by mail-pg1-x52e.google.com with SMTP id 41be03b00d2f7-cdece95eca4so1466458a12.1
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 06:18:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796653134; x=1797257934; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DVLUDdpIjCA+hW6qooQTKGaBbCKxDH41SXbOOf/o7Oo=;
        b=AxA5PNF1lHhq+jEdltHreqFgfkD+qy+KkItxYBnd8ttox8HLKb3teH3w1+Is1oYR3W
         oNw8Sp3EEVGHnjQgGXzPhewmfg0DoPDgQVVIVuTpQ4JZFAZ8SuQhyCVSMnq3smrHEhOE
         /FW5ZCc9rG07B/whSBcll4lkV20HXijrBx2dUva8eo8Twqn7LZWPSUXyZVZwPjuJrCtH
         YKVFTMlnRLWSblTZMcyT7gLhplc3314EKz8Mzf+gun6vub3U/7l6lwmimgD17QYOykLt
         cMNoY4b3qvYgTxSweJdbYCFbpu6A8ZhTYsxNNMkVkOCQWfOjDc07z72YYmkIZ/uOeo+A
         /c1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653134; x=1797257934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DVLUDdpIjCA+hW6qooQTKGaBbCKxDH41SXbOOf/o7Oo=;
        b=MvoM6UoGWJLS/sqtB3al0daogRhOkIKl8jENUkiYEDqq/o/Vb1ukjXiLzXcchr7wOm
         kYGNS0aTDAXKBzvlRJQ84dAWnfR66tnbIkl3vSKm1GDsqGNtAzcbzsNx5IxawINrq5wa
         7Mm6gLS6EFGyyiivs7y47pGCE6OVKDiHFeALFwrX7HX+RSpYPjt3HMb0w+rLGaQTKxyN
         CPxcYLBiwSMXVsPycmuYHgqUoJNYXhwaMP6Vkp3U0rZDMTQKw2rY2JANtdOJaov3+i/V
         NNZaNGa6V8GJGw71eb7q1CTRdkIwMMpWXf0+qZUGKqg71iaaGz80+Af3sIounLSfDZAn
         /aLg==
X-Forwarded-Encrypted: i=1; AL+hErGEBY2hilw5oZwmaleQ3Jwzc3iM8bFwuic8RhaCA+UfY/5XtJKQSIJtF6SAcHobS53SvLYGfLZMtqsuS0XgBA==@lists.infradead.org
X-Gm-Message-State: APuU4Z9mQqS4u2OhG3+PiFPVy3hPx/zoNvZx6PUkZ5LXD6GNBwsZmwIb
	Yok1Pfo10x73hU+uy2ScWGq1ynwNBgWkO50QPpYSkyAGIeX8h6sUFJdA
X-Gm-Gg: AZFdTZf/UQMt5NR0sD5xEMbYZhKG6HLlSo6kZKN46rwnnUAiiYJv4jl0EoPt+nhVPKM
	uLPHoLri4W69+YrOzsdzsxUoMVOqBZqwDOEz9lQhKzFG/pB9EklxNGvYVtAJbZENg4n/VJixq3i
	mqqSt6glmqjL8gIkCeRiBuwsZkCUY6Q8pUt7hSraMGUHSWnXx69dkbdSlvm1+Cf7WZZfkDrRVAI
	qdsX6a+5J0d8iqKzUS0dpjT/K14hEcL/N/Y/QkcCy6EuqyFBAQliZcGpjd7Wl3ZQZ6m1CtpnLpT
	8BVjU1MP/c+YQFcQEmJ+lSYE+jNNjV2vaIFzSXG1NyX4yFu9Oz1/KWAMUOZ20UA3jkLnM4pX/+7
	/TWG9PFTsDNTPlSdeyjR6NVlq3BHeyWEBtTseGReuFZoH/2r4DhTPhwy8A6MMLrw2/JRzVzTzDy
	y2klSlrFCNgRJxe8L0nRY+K//bvI1Cdu1RnF0WaexZwl963Fy3aJe7L8PaCRkOutt4shEpICpAO
	sDOghJ/0qVYBoXZPMF6bLhFoZmYitXFGC5uqGn34ekiGBfk1/WdYLOtpPYOP+4Rrs5eGhyya5fL
	jy+JgcLM70Ec
X-Received: by 2002:a05:6a21:6111:b0:3e2:aaf9:3a17 with SMTP id adf61e73a8af0-4156173ffc5mr10394244637.25.1796653133557;
        Mon, 07 Dec 2026 06:18:53 -0800 (PST)
Received: from plex ([2406:6d00:a27c:4200::7be])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237e81c0sm5085334a12.26.2026.12.07.06.18.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:18:53 -0800 (PST)
From: Chris Scott <gilroyscott1970@gmail.com>
To: lorenzo@kernel.org
Cc: netdev@vger.kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	pawlik.dan@gmail.com,
	zhengping.zhang@airoha.com
Subject: Re: [PATCH net-next 3/3] net: airoha: npu: use coherent memory for mailbox messages
Date: Tue,  8 Dec 2026 00:18:43 +1000
Message-ID: <20261207141843.99971-1-gilroyscott1970@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axazK1i6rGKqvSIs@lore-desk>
References: <20261207120955.88611-1-gilroyscott1970@gmail.com> <20261207120955.88611-4-gilroyscott1970@gmail.com> <axazK1i6rGKqvSIs@lore-desk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_061854_594372_0B2482C1 
X-CRM114-Status: GOOD (  12.84  )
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

Hi Lorenzo,

Thanks for the review.

> why do you need to use __airoha_npu_send_msg() here? I do not think you are
> waiting for a reply. I think you can just use airoha_npu_send_msg(). Am I
> missiing something?

airoha_npu_ppe_stats_setup() does use the reply: right after the send it
does devm_ioremap() of ppe_data->stats_info.npu_stats_addr, and that
address is filled in by the NPU in its response. With
airoha_npu_send_msg() the reply is not copied back, so npu_stats_addr
would stay 0 and we would ioremap address 0. It is the only SET caller
that reads the response, so I kept it on __airoha_npu_send_msg() and
left airoha_npu_send_msg() without a copy-back for all the others.

> can you just move it in the for loop above? Maybe you need to move even
> dma_set_mask_and_coherent() but I guess that's fine.

Sure, will do in v2: dma_set_mask_and_coherent() moves before the first
cores loop and the mailbox buffer is allocated there. The DMA pool is
already attached at that point (airoha_npu_reserve_mem_region() runs
before it), so the buffers still come from the pool.

I will wait for the other reviews before sending v2.

Regards,
Chris

