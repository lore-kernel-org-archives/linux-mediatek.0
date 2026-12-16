Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9427E606A321
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 10:58:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=szR0EuRN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O7QtgpkH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GRv1nJkdX/dNXut3Tz/k1q/esfKtMp5hz+Y78DE2Vso=; b=szR0EuRNDCi/Sx
	JZV1AyYKpG9TBKnnlgnV4EoIDPzJ5QgPEdP1uH3Hk8L9utJ2nDJM13TXVwQm+k3nS2Y+EsmCVGTs8
	SJ4LtHtbcdbS/JV8Z1weR9g0+h3s0DJC3aQ93lb1/sgfwMAMEOFgjhnOGPNgtyECUh4NGpyNXO7WM
	fSoZRifygD5lXiTZR19O6wSnlEm5JzMQ801ELS1UIaeuNKnPHFeOrL2Ow7clVKve8H8tUysThPn0w
	09ehRDidQ+luCkdGjxNVE4B94h3CkUq2P7cSANlEqGa9aWET3/vWrKgYP8xIoTeigeQC4OoEci5kW
	Tm9FU8oRfWvmhysMuScw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmiE-0000000DU5D-1L8D;
	Wed, 16 Dec 2026 10:58:22 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmiB-0000000DU4B-28h6
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 10:58:20 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so11475575e9.1
        for <linux-mediatek@lists.infradead.org>; Wed, 16 Dec 2026 02:58:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797418698; x=1798023498; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GRv1nJkdX/dNXut3Tz/k1q/esfKtMp5hz+Y78DE2Vso=;
        b=O7QtgpkHa+nX5WXQn+Iz305usNmJKXRnBfQUn2JS04sXjpvN031RwAjjid4UqZHY8J
         AhdjXOgFFLKK4JWWU5L+irQbeF0hmVjk4bWzz0t4Gfdio6KMGAPeHlNdnDBnsEZ0nebk
         Z9FZXdK0wL9DrmFpY0i1WRcoEii07iOUle/N8PYEsF2Bm9Qis20CB9fPhyxnFaG7TI1e
         dqA4E3z3NctKdE6K4FvcQgLOTjuqX2Fc7ksIIhjRZSwQbd2bdFg7P0G/CwuO57D8aPPn
         ZQlMXtS5WsK2sypR5+ckg8IsdBrMfdiQeEkMsPkcnezJg4RhB+DubdwzKx71b1N/w+Gf
         LtIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418698; x=1798023498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GRv1nJkdX/dNXut3Tz/k1q/esfKtMp5hz+Y78DE2Vso=;
        b=kp2ZvRbM2dWjEhA6FNzE4As+LD9+iZNLWeDipBV9PkqnugWh1EyB5NErGfZy+M1/z3
         c3tObwBuO/A3Vcqj/m0wctWuUdl4jk8qOBSFi+zM3YaismIfPuw3zmyV+ZXFu/0WJ4oB
         0j6JjZGde222XLLx/+RsDGLWqO4r6w3Zr+A9lAW325sVC1Yzwtj1xdieSDuXYXTYJ2/4
         SbFEX+DSZEe3fuHzZrUNqo94DJK05hPTHfu4YgbWIgJ6Cc37BlcA8H64GAGLAQi3C0Kl
         CZ5H1xCXcGi4YPbZmKu3d801ZfFT6ilFEmG6bi5lxLPiEJLEOOWr93evivtmwqO55MVz
         ftDw==
X-Forwarded-Encrypted: i=1; AL+hErEQcganATqBw7/SqQXEpAN1gjDImaM9lctCF14qgPlJfgQtoHAvYpCf8rn+RPCIjL4b9gCslRJZqw8apLBGLg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFaweKsFAuIJ4Xg0GHHMQ7+bFbQ4EFmRqsFE8Bc53gKmNNjEA2H
	kSG/c+z8NQTS/gu2zx/utVAx8jT8HrPocORlYxNLU3O4yYZGQX6VT1V5
X-Gm-Gg: AZFdTZeq26TX1hi0RXj7DzJXzytHOKq5KRdOP/GynEkGrSO4AzTGIDjX+ob1d/9TFCB
	F03X1cs6OUskeLjOWIISPi2CawyS6EDiOFUec8/hR4bmO8vC8T1yxq9YqMTJyMlX9Men22CY/uE
	ul1RFDSvUcpY8DJoJWA+CObZWCIVCu5WSJ3VdxWJjdHBjGln8KWUiQkCeYLV8La25DBn6jZ+a9K
	MYj+2EKfSOsBC3FPfl0CQC32eIU/vt5KyfoNKj+MXmqW07YHS9fFOl92ASqEanwkD+iXv4rd2LJ
	LHtUFSP69G0t5YsMSolWd8P5LzKX3gU70O89hcCg1xXNlYV1m4Wg7ZV4rOxURvvq1PyUMbbYLU3
	GOD5S0U89jU3tMl7kSi/bQhsR/u/FbwtcvO0ldPg2VkqBglXT5yVj2+wihGnRlPbprDhxZ0ENKi
	2K3kplnUh27LCs6JIu4aALowZZdJ2s++tusbu4iYQY8Njkr/AyOjDvN1kgohitDtOeryjlVtTWl
	/ly9fzj2MvaXGFhQ6cbrs4t4fx20KjTjmcQmLeT8mYOh8DTUItautaFrxmW1UEMh3YMcdMwpmC7
	3a3J1azklVwx1LSbDI8WSUmeCxUzhs9Q4/t5JczXZFxwXFn0r52ozeGaBBDKRHMI
X-Received: by 2002:a05:600c:8b72:b0:4bc:1a45:73ed with SMTP id 5b1f17b1804b1-4bd92e6297emr38638805e9.35.1797418697456;
        Wed, 16 Dec 2026 02:58:17 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.158.203])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e7695sm4799425f8f.51.2026.12.16.02.58.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:58:17 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: ShanShanZhang <shanshanzhang711@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Lee Jones <lee@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
	Benjamin Larsson <benjamin.larsson@genexis.eu>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v3] soc: airoha: Add EN7581 GPIO system controller provider
Date: Wed, 16 Dec 2026 18:58:10 +0800
Message-ID: <20261216105810.154876-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAD++jLmMrot1mf9EQPeyZf7pzf40-taDz3eihsTs+gUgKhLCjQ@mail.gmail.com>
References: <20261209124817.322096-1-shanshanzhang711@gmail.com> <20261210074442.386124-1-shanshanzhang711@gmail.com> <20261211051729.542007-1-shanshanzhang711@gmail.com> <CAD++jLmMrot1mf9EQPeyZf7pzf40-taDz3eihsTs+gUgKhLCjQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_025819_559044_363A4F25 
X-CRM114-Status: UNSURE (   8.91  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 2.8 (++)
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

Hi Linus,

Thanks for the review. I posted v4 as a new thread with your four
points addressed:

  https://lore.kernel.org/all/20261216092244.125599-1-shanshanzhang711@gmail.com/

On the Kconfig question ("So if we have pin control we select sys
control? Why?"): the select is gone. As you suspected, the provider
already defaults to y for ARM64 ARCH_AIROHA; PINCTRL_AIROHA now also
defaults to y there per your "otherwise make it", so the select was
redundant.

On the registration: subsys_platform_driver() as you suggested. A
plain builtin_platform_driver() registration would happen at
device_initcall level, the same level as the pinctrl child driver, and
the built-in initcall order follows the drivers/Makefile link order
where pinctrl/ comes before soc/, so the pinctrl driver would probe
first and publish the sleeping regmap. subsys_platform_driver()
registers at subsys_initcall level, which is strictly earlier.

That ordering also answers "Have you tested?": no hardware was
available, so there is no runtime test. The children are created by
of_platform_default_populate_init() at arch_initcall_sync time and
have no fw_devlink dependency on the parent node;
device_node_to_regmap() silently creates a generic regmap instead of
returning -EPROBE_DEFER, so the provider must publish the raw regmap
before any child driver registers. PROBE_FORCE_SYNCHRONOUS only guards
against driver_async_probe=; the probe maps MMIO and registers the
regmap, so it never defers.

On "This never is removed?": of_syscon_register_regmap() has no
unregister counterpart and the publication is permanent. An unbind
after publication would free the regmap through devres while the
syscon list still references it, so the driver is built-in only with
suppress_bind_attrs=true, and the publication is the last step in
probe.

Best regards,
ShanShanZhang

