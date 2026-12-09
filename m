Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCE3E606A31D
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 16:01:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W0nOs2a5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qVq5TMbo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Kg0m/Ky0N0XvRyZ4YX5ydnu0/aSAd1jJfJUjU92G2Pc=; b=W0nOs2a5XfIyic
	wUJQs1hTZUe6m2Nws6a3d41a5A5hGrioz5hCKfny/tuolHmpcDtO6oEX7BWXIJStSsfPhy3lU2BWZ
	eOMib3Fy2QaYK1DRF5NWuQo0mq6SRy/Ee8vvKoISkFdPCxSjf42mLyZUtejFimzmVAfq58+VikLwR
	oISBnUq3DVjIFBGUUMJRw3Hs3T28f1ypedRXlP2qXcGWI9/Jdra+fVxALY2Y+/k2y0Dmllngmk7Bj
	Nnjcy+EiWMIATstv1lMdtGfqzT6zJSoIOZwAQqFejmoRGYT+UGv/mfF7WVXxbxgzXprDVvWmmIaGw
	9AzXYbnMeBcXUkDg+JGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbK70-0000000CZGT-1w85;
	Wed, 09 Dec 2026 16:01:46 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbK6u-0000000CZCo-3rpk
	for linux-mediatek@lists.infradead.org;
	Wed, 09 Dec 2026 16:01:45 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-3874cf36e63so1660990eec.0
        for <linux-mediatek@lists.infradead.org>; Wed, 09 Dec 2026 08:01:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796832100; x=1797436900; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kg0m/Ky0N0XvRyZ4YX5ydnu0/aSAd1jJfJUjU92G2Pc=;
        b=qVq5TMboYBjWBhXkA0nuK78tjHsWyetjF3YlhQOgFivTpuO50dEg/FFQ1ZUUcYZdIq
         U3fiqDaCHYUUPENu6PEV2g34OZJat3LSoPOHFh4l6OJitFfOc3j+NOx/gH73LyAe/4AJ
         txNbDN+Dp9LN+etcdenSeFV3x7vj7zlbMoB0t1MzRpHRSw7Y3i60cSiqeMizSXXBgBle
         Bq2z3cl1zb2/RZ0xm3bsmYfFoKzA+w64/Fi7K2lQ21mLSmmKtyo5rIwBhs7zog5U6kYd
         NOJDLlcQTD19k7lziJ331n9YLAhvLt8l6D8FLvjZqLyl5nbSmV4TjZtwrhKMpeItAEfA
         pZ5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832100; x=1797436900;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kg0m/Ky0N0XvRyZ4YX5ydnu0/aSAd1jJfJUjU92G2Pc=;
        b=HojarZeG59cHr3wQ+Y2q5DN5wiSuyyJpaiRtT5rdQ6xaDW4/DU8ydTtTTIZSajRtSt
         YH/Y6Xx0pCUDDT7kOk5lA3eD1NUP8Wyju1HD76V32fyzYejLzLlxkC1HKTvyd5dgqmGB
         9kcRACcJhozkSpQzTfvT6qDpjRJncvsHS/P/u0c8l/g8McVrK1YcTYy9hwlUVEy8K+xC
         cwbVuv3xe+82Pfb+HsXnL9Ibt+FTLRgrLL9jzcVnIr60ZGR1ErxeBNV3BFF2z2RVeYxb
         CxAXZuNbj64PdUQTQgcQoaH7s7Q2LKFTcjLyZY13DJ5NQfdsUbXoVv2lv3yL2r5hGSqz
         9VYQ==
X-Forwarded-Encrypted: i=1; AL+hErGhBF1Xy0OxJXN+9O5KEG+zWBSpt8gq0zopFiKQZoO1hgKbMdvoD+Ir6Mex3XwjfL6XuXs1f8DxBDJ8tXXq1w==@lists.infradead.org
X-Gm-Message-State: AB4q+uGzv6zv1KHaBO5YpLxMofpHGUwhkp4LAxO34y6+V7ErwMTJ3MGi
	B6GZH9aMmdz9l4o5cDMEvh3VPGvmMbs/hEjzWsywF8c7pXeqmfkHNglB
X-Gm-Gg: AZFdTZfb35PwVmnlR/EKj2bOFUiXeevvAmKLDjFFsRRs3hPlXgJf/PylpL9e4Pb3LsO
	EL6+bGCQxXfs02e2OgA3+WBbWNjhyUt707VCmiOnYPeIaKRXasaemwsPQZeJ8TrDUWzQM373x2f
	BMKgGqaoL337e+vwFwnaPV8j7AkePPG5QTRlx/5w1qkpE22CmiNRDD9E2GInOPLEQZGIXpcSsb1
	McvlpH9HFGF9P6JIbpv7ShpKkZDt4eEGnsSHuMvOEnwVngT6HxQyVrgdUmMZXOPDu8Vy4vrgk/5
	F2gehcAtzS6ag71/a5j6nMEpEdhWFc3B0wKZwAWRtI6ND5O8TqjGrZJU/jcLCSP+EmcogwXnLv+
	LYCNTOuZlPwQwQAQNQwbr/X/zOjFo1VDLz5dHPysrHKQOFA3X4lTdnL8HorM3kzGTWquLoTdVLZ
	2q/mii+kXyQwOSVaKlrmhqrsqa0V1qQE0Ncf1ayAYbcwiD/hGzb755yKWq5U6/jtkvDaCifu6WP
	P/s7BVZKmSajPk/zcwiW/RNL2sMoS8l87QuEzjNNbfg9Ur+ljtXAX5rCYoe9051m8/34K5fzdJ1
	DfeeChGSWhCo44do9mhXQPEGtlO+mvnkPFP7QPqXnq8q22F1iUR5oQ==
X-Received: by 2002:a05:7300:b905:b0:384:3123:a0cb with SMTP id 5a478bee46e88-389bc3af106mr4091136eec.27.1796832099366;
        Wed, 09 Dec 2026 08:01:39 -0800 (PST)
Received: from plex ([2406:6d00:a27c:4200::7be])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef9b84bsm8797867eec.19.2026.12.09.08.01.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:01:38 -0800 (PST)
From: Chris Scott <gilroyscott1970@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	lorenzo@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	pawlik.dan@gmail.com,
	zhengping.zhang@airoha.com
Subject: Re: [PATCH net-next 1/3] dt-bindings: net: airoha: npu: add DMA pool memory region
Date: Thu, 10 Dec 2026 01:55:43 +1000
Message-ID: <20261209160128.2491709-1-gilroyscott1970@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-256412@kernel.org>
References: <20261207120955.88611-1-gilroyscott1970@gmail.com> <20261207120955.88611-2-gilroyscott1970@gmail.com> <sashiko-outbox-256412@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_080140_967620_C5738E88 
X-CRM114-Status: UNSURE (   5.48  )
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

> [Severity: Low]
> Should this schema require memory-region-names when memory-region has
> more than one entry?

Agreed. The driver only takes the firmware region by index; the WLAN
regions and the DMA pool are looked up by name, so a multi-region node
without names would validate but the pool would be silently skipped.

v2 adds:

  if:
    properties:
      memory-region:
        minItems: 2
        maxItems: 6
  then:
    required:
      - memory-region-names

maxItems is spelled out because dtschema otherwise fills in
maxItems = minItems and the condition only matches exactly two entries.
A firmware-only node without names stays valid. No in-tree DTS uses the
NPU node yet, and the example already carries the names.

