Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A15606A68E
	for <linux-mediatek@archiver.kernel.org>; Tue, 22 Dec 2026 12:25:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kSuhSi9x;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=J2hfp+KE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=p3HVTaQPdPQLSHPfvE9P2B6pCrU7JwpFX9pKnPSEGuw=; b=kSuhSi9xkPlPTm
	+pKBgB/C36nkJhdXVsjD5iXTmC3/hJ78lrrHimAa6tzhAbQ0/YQFbOgyegYXzoFhB4dhxx7RkkLLm
	uVdkGnXwGUVmy5yD0LzzHnLu8AiwPugn6rbyBS1iaRVaaVo2V9Gz4NlHQNaZKaV7uRPLld5WeFvlm
	rmc6i/z2Mtd+b/xSXnvIsy/rJ3YRGijh9R62mLgF4tcImoFopqnIIFj7gBfYUDvb3LWyJd1hx+V+h
	9+drOBRP/zqndZiKqU6EplvfGa67s6CaRGmnlmDGnggfiGeA2PKsUuAXVx9kOHYVVAtm9yXmX+/B5
	8kdzD/q9GTJ5Kavn46EA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyvx-0000000AbzV-2820;
	Tue, 22 Dec 2026 12:25:37 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyvu-0000000AbyS-3o56
	for linux-mediatek@lists.infradead.org;
	Tue, 22 Dec 2026 12:25:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797942332;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=p3HVTaQPdPQLSHPfvE9P2B6pCrU7JwpFX9pKnPSEGuw=;
	b=J2hfp+KE42X+yZwVTuwPwfYJr7fjKntTsD5nnZVDk+qpuNAGMOktwXRUswVykFwbajJwvC
	ngqhqZSnisZB70RCVrEmP1DT0dQEIx8WRQHjjHlej5YIMNqswI7Sm6bhrK0rcIReBKWVuW
	DaWhXR1tjl0M+7qYB3y/+yZgfTWbS60=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-659-W7l_ZaoHNBimMCc7zr0oiw-1; Tue, 22 Dec 2026 12:25:30 +0000
X-MC-Unique: W7l_ZaoHNBimMCc7zr0oiw-1
X-Mimecast-MFC-AGG-ID: W7l_ZaoHNBimMCc7zr0oiw_1797942329
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a0284121c6so11135505e9.3
        for <linux-mediatek@lists.infradead.org>; Tue, 22 Dec 2026 04:25:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942329; x=1798547129;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p3HVTaQPdPQLSHPfvE9P2B6pCrU7JwpFX9pKnPSEGuw=;
        b=Fa22WrTN8gIn9S+gAthB0Uu3ZpV57BFLjA+ZKutsU2QZ4lXovWKWEozAgY00pLIONQ
         bawY/5AN2lTKWN8FkboIerOFODSOuZkLC2q9EPcCYHEmlqBpLvBtpNarA+8wOYG+dqMR
         YGU/VmC56Z9nL1X97YjLAf0VJ56plt1qK4fRu7MpRHPq2bCiMlY9LD6zPWRXC/c/x9CH
         vXM1273qTJSCLIzCnYxKQeaWnSI+OkCJGfxqffiJ/Zq8mgGSY7drnLW/JMKspS816F6D
         /HM0lSDO5N4idUKHJzl+ibLgS73e3z8LBVm6dcqwADM53zxSRX5e+waCyB4tkoTn8XzR
         zcgw==
X-Forwarded-Encrypted: i=1; AL+hErE932WZfrCGFzeu3OFHMog9GTjxIWQ/mIIq+vr29SIHqN5pSU6S9STqRdCDTAaptl90rvypsotPxX6lmSkCcQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uEx/V0c1G1CvUSGnTJ5JfqV1+8P8t/bi++eo8Y0BzzYACBnnuM5
	VZZeM66NCnYnfzx2QKtfRi6z+B2r/eqiMDK/fh8VMFFyGsAAYJjkYvLXg5GNFbB2PvspgQWfvyI
	zUi2X0kRoPLemIz+tIh3xxpwegeVtlvHV3ujDQQJxPNztk/bIBrUGzluc9F4OUMdYhAwlUJkX+A
	==
X-Gm-Gg: AZFdTZfyP8rsbpdcIDHXQ8YzcpMpxSpttqXXFKnzHmX64Mx2AyqI+gmtUSTi00tmxon
	LJ5E+tmPPtfO4cBKaEcWkm6qbVFXNZ9vuZ4J+izvpt2ztj/JVy9njQ/9/uRpQKXc4T9ILrmXcnX
	akAOptlnQPWiAiPoqnoEwcRkiPnFpddsVX/5Rl7p3MnLh4nwEF5LTwrY/0PRi+FvIwZ1mVd2lsI
	EmCV7AmWJMEOQInUx+HyORtJEEBFlUI80SBqLCAjf/kAtscFdOSSqrXElcOIRjZRNiYDPzwaLuA
	QDxeaNEbT6UlpryjgL8L7/PGxtwJMKfG89R7LKK6YCdTN7EYqZ3P7Ctb74DlDNOjjwRz4akCJhe
	d4+feXNIU3mJxRnJ9peDK+dP8sVM2ymZ72rlmGC0lcC7uK4GfdtsUdxSxH5nzLOz/Gpw4OnTYNi
	y8EPQLfnblAfT/rbARCzz+MYmUsbsMbhXQsopGEgrqR9mataiXSuIfBOU=
X-Received: by 2002:a05:600c:3e85:b0:4bd:86e1:712c with SMTP id 5b1f17b1804b1-4bdcf8dc30bmr33751095e9.27.1797942328830;
        Tue, 22 Dec 2026 04:25:28 -0800 (PST)
X-Received: by 2002:a05:600c:3e85:b0:4bd:86e1:712c with SMTP id 5b1f17b1804b1-4bdcf8dc30bmr33750545e9.27.1797942328420;
        Tue, 22 Dec 2026 04:25:28 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm257966115e9.4.2026.12.22.04.25.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 04:25:27 -0800 (PST)
Message-ID: <a2f3e37b-4e89-40a5-848e-5c4bf7a19fb2@redhat.com>
Date: Tue, 22 Dec 2026 13:25:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: dsa: mt7530: refresh port isolation when joining
 a bridge
To: Gleb Pesin <dormancygrace@gmail.com>,
 "Chester A. Unal" <chester.a.unal@arinc9.com>,
 Daniel Golle <daniel@makrotopia.org>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: =?UTF-8?B?QXLEsW7DpyDDnE5BTA==?= <arinc.unal@arinc9.com>,
 Wojciech Drewek <wojciech.drewek@intel.com>,
 Matthias Schiffer <mschiffer@universe-factory.net>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org
References: <20261215-mt7530-isolation-v1-1-d7a116ad41fc@gmail.com>
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261215-mt7530-isolation-v1-1-d7a116ad41fc@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: t1_j6M-37UvtsEWH0QRQJ1Lgglta4nKU_sEkS63uGtM_1797942329
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_042535_008973_68A3DB2E 
X-CRM114-Status: UNSURE (   6.51  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 14:20, Gleb Pesin wrote:
> @@ -1554,10 +1553,13 @@ mt7530_port_bridge_join(struct dsa_switch *ds, int port,
>   			struct dsa_bridge bridge, bool *tx_fwd_offload,
>   			struct netlink_ext_ack *extack)
>   {
> +	struct dsa_port *dp = dsa_to_port(ds, port);
> +	struct net_device *brport = dsa_port_to_bridge_port(dp);
>   	struct mt7530_priv *priv = ds->priv;

Minor nit: respect the reverse christmas tree order above.

Likely not worth a repost, but the `net` tree is closed until Linus
will merge the pending PR...

/P

