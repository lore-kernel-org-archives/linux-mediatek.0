Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87AE2606A693
	for <linux-mediatek@archiver.kernel.org>; Tue, 22 Dec 2026 15:37:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=esO7yCwO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UO9rJGsl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Rf83CKuPBpVtSTjkgr/ye9hGpVoOEJjeEUj2itkioTU=; b=esO7yCwOWDoc/TBVbUMALuD3oq
	KpN+uRyw9JquyAdNF25MeWB6DuimppwwvluxJgVrNIAKe7BzZaonY6x54gZ67W1CwHWQWep5y21Dm
	BDU6czlgFVkwoja0grrOxqXMqaRWLNS5IeqnGjLYHf0BNRbdXLADKJJfSg4LrRFEnr44YmCoOOnZp
	dkv9DysQMUvPD6IwrmcgvJB7D60pTdIlRnsW3Pxl1wzyr/PHKE+OoLYf85VEOyL4i9S1wjQ3VT9bg
	s2L3lE1/D+pTVsI8qMp14nrjfC1/5/BZxD+XYp5gRc8qzDrNgbxUEBbN1WHbFDcjFLozvmD9tVUpR
	aamDeskg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1vb-0000000Awyk-3n89;
	Tue, 22 Dec 2026 15:37:27 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1vZ-0000000Awx6-29iM
	for linux-mediatek@lists.infradead.org;
	Tue, 22 Dec 2026 15:37:26 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so5324815e9.1
        for <linux-mediatek@lists.infradead.org>; Tue, 22 Dec 2026 07:37:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797953843; x=1798558643; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rf83CKuPBpVtSTjkgr/ye9hGpVoOEJjeEUj2itkioTU=;
        b=UO9rJGsltJaQp88ednp1UPAAS7C29/9m0atsFTVuHcnemVPFsMxxdpvImFot8Pu8wD
         KGiHfN6/o+idSYc31ZdsMWepBZKEWzwcba4h9A2rqdd/0QYPaP95VCpPLls7ZHZdIzgW
         Cdtcc+wgGVSFtZE9GpD5Jnqs1tEnnTIYT6aKpqq/BFllvAiI+kPRscpg7T3SkLtx05GV
         KtaZDnenh2xOXEm0a459umZSeri6Z1JauzoMuzaCTDLDcvbqL3pPmS0MS/40jza194T/
         18xaw5xzeKkYieYQtqp/C2SBgSzkEJ0i6J7tnuNpUoHIDSAUqutu83aoPC7Sz01mVvti
         zcFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953843; x=1798558643;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rf83CKuPBpVtSTjkgr/ye9hGpVoOEJjeEUj2itkioTU=;
        b=in2kAUtqxxkRXdYYW5ajpcAonGXMjJ/1o67p91TYobouePiPta9Y9qTDGgBzPAKwgt
         2fl5PrbCmotY7kAGPLQCSWVv+PId/Q5fsBxAsdV58uU3sdxUCd/29d94ndRXbIlnmyOg
         SXYU4pYy1v1qu6f9TJSvCotj1cLAkeN+/AFmnFw9XB80VmUJALF0giVdHroazVM/O096
         S+7xGpY45rnWnZ/5gSrY8Jvk16dJS5GSdMgx471b5t6SbINpX3ZJ09W1UrpAFWjEHRyF
         fwzCcRV2rNETbKXuCGALLkT3+ZypL/Yf6VScjWUrWqcGViOMWhxZ5f8qPqkKbmFbVfAj
         tY7g==
X-Forwarded-Encrypted: i=1; AL+hErG15+C38hn3nLhtIN/ZusQIbY+8rpkIieAiMzOsAZEYubzPkHuhrE+xHVJRgHPNUse8iD8buLHNHCPzD8AIyQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGudTYZ80H1nLIh6bbaTbCBEv+wXWyt8E75abViXnXUFWO+1NJb
	a189Tx+YQMlwp+eQVxT1NHEkXh/3EYWARSAHfZR8BDNNaBbZEShFco7c
X-Gm-Gg: AZFdTZcV4C012cLzR4g3lP4vFKr5dhDRRhfx4prKomZ3wzMkN8t7icSftytQsyjtJkU
	kIMf3FWNj/wGPJaDp8wzjnLKuoygsYsss4HTz8gbws8gHOrVh/D68yVs5OAcydAi3O8HFTdoUF5
	KhoK0eAXOjtcIhXR4rscrYPTbO1idpL+04AvPNvNO/CihFJ8Fgh000MkVzMAMfZgmx3WrbykXJE
	H4js/ZC66Fzie2wdLv2GAexUM53JmSu49n8VgsMnu8mq5/Qludl5dGffSMilnHRYZY6Ll1SSyYi
	8zUaKswWhMgLF4Hd4mI5xu0e4fEeouw6SwWbmBKaCq8Tbf6AiNwygwKI33Ts2rWN8naRVzMkZ4e
	vQ1IRVZ6wBfUyZs8R5OLvZYbUXbXFv4C2aGcP0lJdTKXF6thAt1+QZvoO3RWaYBfO8h6+ph1XIG
	EzeiL1WHErgN2HSWteg1E+o15iyDy3eD6VkbpHIizo7wfjNyqMnv7T9z0u7L+oq1LAHM3ZRH+OM
	Qkp973nDOBdRxOE6NeM1EDYPcuSEBuX1B2sijqB7UBa1fK6pladCYrc0FPzBz+ph4FdvxLc2fQT
	pl1GN4TddvZfLlZk0xu5i5PVHvGoP19ekhAHyL4Cmsikyr5NsGPW+K0MqZ0ZyD4LcE/XncYPC5v
	ETeP5ANU91s8yPStxMQH6JQ+3z1IAV5dY9wTNzMczGFnPW8abkVLli9DkLQ58HEauOw==
X-Received: by 2002:a05:600c:4e08:b0:4bc:36a1:e30e with SMTP id 5b1f17b1804b1-4bdcf8bffbfmr44738985e9.31.1797953842965;
        Tue, 22 Dec 2026 07:37:22 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (ip157-104-231-195.pool-bba.aruba.it. [195.231.104.157])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm251430705e9.9.2026.12.22.07.37.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:37:22 -0800 (PST)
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
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Cc: Christian Marangi <ansuelsmth@gmail.com>
Subject: [PATCH net-next v3 0/2] net: airoha: npu: add OPP table
Date: Tue, 22 Dec 2026 16:37:07 +0100
Message-ID: <20261222153711.369425-1-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_073725_567284_90256A76 
X-CRM114-Status: UNSURE (   7.36  )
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

Changes v3:
- Add dependency for clock and operating-point
- Address problem from sashiko
- Better handle probe order
- Make devfreq optional to support old implementation

Changes v2:
- Out of RFC
- Add documentation patch
- Make clk optional
- Drop redundant dev_set_priv

Christian Marangi (2):
  dt-bindings: net: airoha: npu: add clock and OPP property
  net: airoha: npu: attach passive devfreq scaling

 .../bindings/net/airoha,en7581-npu.yaml       |  30 +++++
 drivers/net/ethernet/airoha/airoha_npu.c      | 116 ++++++++++++++++++
 2 files changed, 146 insertions(+)

-- 
2.55.0


