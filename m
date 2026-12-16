Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81406606A689
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 06:37:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z5tdmUT6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fGwOKo4J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:To:From:Reply-To:Cc:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=H4mXCR/5lpHEPHZuCvvDeGU6ZMJZqYzldukf976XeKw=; b=Z5tdmUT6q+Fudniqjcy1ARlAxC
	R7R/TsoVbZq/wxxAsLASviQod6v01eXXhbJEthu/jRLSnKwzHF8KCu7x8ddH3SpQyNecquB5C4713
	6mprJbpQV/V4KRuFgVVOEeqxUY0Xu/FbivrsUn+IdwpddHXwc05y38ACaiYDiRbDNNOqEbtIMDVvu
	7RiCHlEXvUyoB7ShWOBmk/wx0rtiBPJn+EDEXLCApSHKIJZAE0505PeSdBVaw8Q8CC1U2wDP8v/9f
	1KU4wanjSIyOu+w4cYdazI7KNxbN17h1/UPld9+P0PMkAIUCOKAJZXAaaWFSBAfGOGpp1/HdD0zWp
	loEpQdLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdidp-0000000CjGp-1140;
	Wed, 16 Dec 2026 06:37:33 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdidm-0000000CjEK-0Th5
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 06:37:31 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-48e09aa5264so1013909f8f.2
        for <linux-mediatek@lists.infradead.org>; Tue, 15 Dec 2026 22:37:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797403048; x=1798007848; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H4mXCR/5lpHEPHZuCvvDeGU6ZMJZqYzldukf976XeKw=;
        b=fGwOKo4JtG1x6hMd2OkMm10SYaA73mfouc6dSUp83Icr1jJZkaYOV1YPVwf0hwCxnQ
         jQPsB7cqS4wQFBjKPw15jS+Y1srEMh8oSBYTSmAVBhQIGqh8Czw/dk4Lzuit0Ko+MeIT
         FPNtz6jic4aUNUMnyA0Xeb+n0A/vcsq62w3npdJAg1w2cTMRSEk/zw8ZPqWz8g4w7ynO
         QHnHoPYCODakOt2hL4WjJ9kz9sAirHvOath7oyaDXOh6+CLrSEGOOwQB+QVf8Vg/6HTo
         Nxp5wF97JgvYXDUYQbJmD4Ko0PTgg65qNVygMkawgQxn3580bzluu+fcvgo1cA0NFM0j
         dBIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403048; x=1798007848;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=H4mXCR/5lpHEPHZuCvvDeGU6ZMJZqYzldukf976XeKw=;
        b=LvZ6cA9DeLg+zZ6NwNnjPB8d+VTAl6oMBHnbFAySBOmL7UPN5iSl3cfqj0Lr7H6TJQ
         yx8dctph3Hc1yEwD+8jn3/mDzDaPfbVSXWJAh4n7s/gIGiYqtISTAIjRn7tp1lgH/OL2
         jXGi1fW44bReqX2w06flSfMev+but9h9ctMZCCHptLVTd6J5Cv1imXfUoi6FjBjH2UoS
         9YhjEXPCNQ3MOAQIIzrOFm8sIgg5nMfikznLknuYJEBQlbPcbemJ6zLa+1lS0dG9qt7m
         ebWwA2ZCkPx9FuMmwlhSZ/HM8z+s+csbzjHdljWk75pWc25MOK/tmFGRywku+2/UvaTe
         yTQQ==
X-Forwarded-Encrypted: i=1; AL+hErGqh7E/SCLC0Kg/+edvAqNkFIOc9kIzKuctAfjN3Zb+E05QsIngilBXkJ6cDMdwlnhhbH5QDkUCiD0AaukNWg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFQQoOLpSF2ZbdWYC7hDtTIgjYMiGTjWHxbm6cgLwhAGWIR91Qp
	Wh92dgOdKhqd+G0meX0jse0HP/aau8HGg3J6AcHrXMM649/UX24AJ0Lr
X-Gm-Gg: AZFdTZfkFvhwZuCTvTfYqwoepp5bTKjjK6YoiGvxiAySBMB2z8aoSEFmOtJLR3Cu9Db
	tahGnZXCBe0zhxSVH8hi281JOdaR4aiJOUDT7DoDAqLKqy916AOSJJ9oIM4OPHTGAJ17LFQG3x6
	NVwruLNOGcIs0XLLuw7ZqFoP3eCtHESSs+DoslqHHuHqkwput1wcxAev86ld5I+55qD6q9cmOrY
	5m04fp86dEvSHEA8go221dyH3b3c2tsOXRGyRJEexGfpR/YrDhYrRGCxHAxVZ46T8m23ggO6pyG
	xV3OCC9dmDltZmjIwoXuP78VeMCOUNP2XC5GX/LoatpD2EZnm89Qu4x4SvstM7S16D/WU76v+mq
	G6CGDBY8aASC65FPbWy2RdxfzTb6ZOh0rkuQ71qb5rNkRoJ+WgomBHmBO7Nr0vRPmZMwOpBpOx/
	jTVD5cb8BeXksAHgVgeK3aNgVXgMJJINGQHlWE2JswIZjVj5nzlm+lsolL+y/U95MfxQhwpknw2
	vOE48LQwdT+BPOwfm8ngpnNBtFTLd+2k5VjtDsvl60PabZPZkH6Lp/MBCdyQwrv83xFDnQICfY9
	MIg7uEfCPxxSSGSEIHrBnKiwPJegW1LjJHyyySyE8e9hfgrsLxAGkn/s4na4qgnJIGG2G+6GskT
	mI6PwL1farU5t81URLENpcrptTqxRUl4MYcUln+bzxMfgDijU4xMGOaU=
X-Received: by 2002:a05:600c:a47:b0:4bc:13e7:f9f with SMTP id 5b1f17b1804b1-4bd936cc78bmr22603215e9.23.1797403048164;
        Tue, 15 Dec 2026 22:37:28 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm135870945e9.8.2026.12.15.22.37.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:37:26 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH net-next v2 0/2] net: airoha: npu: add OPP table
Date: Wed, 16 Dec 2026 07:37:10 +0100
Message-ID: <20261216063717.1771359-1-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_223730_221480_1CF59EC3 
X-CRM114-Status: UNSURE (   8.13  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The NPU can scale to different operating state from idle to normal to
turbo. Attach a passive devfreq that will scale the NPU frequency with the
CPU with the use of OPP table and opp-required properties.

Changes v2:
- Out of RFC
- Add documentation patch
- Make clk optional
- Drop redundant dev_set_priv

Christian Marangi (2):
  dt-bindings: net: airoha: npu: add clock and OPP property
  net: airoha: npu: attach passive devfreq scaling

 .../bindings/net/airoha,en7581-npu.yaml       |  5 ++
 drivers/net/ethernet/airoha/airoha_npu.c      | 60 ++++++++++++++++++-
 include/linux/soc/airoha/airoha_offload.h     |  3 +
 3 files changed, 67 insertions(+), 1 deletion(-)

-- 
2.55.0


