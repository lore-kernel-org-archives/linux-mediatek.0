Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB6D606A339
	for <linux-mediatek@archiver.kernel.org>; Tue, 22 Dec 2026 16:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zgh66/FN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j+Omjr+t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QyBarLYiT54sCfJ7mBKrGwG9zj5pR/1eU7teLKmhLg4=; b=zgh66/FNb4X66h
	DtNdQJ5C8TykFx7tv9CVCesvv8J3BbCkC+v6n1qgOVrjukZUEV5LJClJ8tHw3ezcESspcWk2Qckps
	MKtVES78UuX2938vltGOqrurHZIV+RNNA4RB9DiYd1yX8JN5q7I5BkHNIQWw4u/8WGu/FPkNXI+Hh
	Li82kTP1iQfKnlYom4Aek36otq9JT2ysdzoYBMdYlVpV4foW9cUqq97tvoc5BXTI/+3+JP7Dxyvwn
	nhYqMt/vCb5EZJRMLzlAXiwIdiWf+Ia4JCKiBfQkG+dEVon5lzf7f+DgS3w6KS0M8i2K5m0sgveWq
	zH1zScpeMclXuXWqEG6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2aM-0000000B2d3-1euQ;
	Tue, 22 Dec 2026 16:19:34 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2Zt-0000000B27Y-2Rsk
	for linux-mediatek@lists.infradead.org;
	Tue, 22 Dec 2026 16:19:13 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4efa7b71a17so786706f8f.2
        for <linux-mediatek@lists.infradead.org>; Tue, 22 Dec 2026 08:19:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797956344; x=1798561144; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QyBarLYiT54sCfJ7mBKrGwG9zj5pR/1eU7teLKmhLg4=;
        b=j+Omjr+t9k8nBrg/sllD1Dy5+55zr7Y31ukMktcqEhk1S88KvxRuN9PrhM4xCmVdi3
         uSkp5s9cbYh+hENfAofbabVCgenB2LxXjEN0wt2FLYPObcEUYVbSF71HxLdw5XHdMT5d
         H9lZ7zniFugZCRrEROuRo/kPynZ3V5uJajKoQ/NpkTvU23HLgTLU0oerFXjEt5wiNT9A
         2TxwtfvlFJGmxzAhjbr4XR+xCv4cN2puBeGg1glfwMDI4Xuh/bXg/j+pbUjNPLyHSoyO
         H00J4QuteEyCIVEsoeBnG1qBY1wAZj12X71JjnqKHRAbXC7mdUVAbYVJgY7t2GxhLste
         60Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956344; x=1798561144;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QyBarLYiT54sCfJ7mBKrGwG9zj5pR/1eU7teLKmhLg4=;
        b=OmLGaDArZWidf4t20E3H7NjHJmbh5qqDCHBvlOjo2gEWp3GyXAwdn7fnW20vwX/mHM
         J4PxhEEQe99sP8xmyGZWoNs5avTqZRCLFhVEWj8ivKhkU0CBjKxqQ+xYeVFFrTjAd4Ka
         +SnEGwGqwNcWKSEq546Y4YcYe+VUPBvkaXUwGX6/Rp4pqsHYteswvgl6DebbYUThz3us
         Sv26+d579GPZP/eF2ZaWjYHJCLeccZS5pq+OPvFBFjbvS9lyzaFjD8O5gR2wSLHC1Ddc
         lZnYFfKpv/EeOIbz/2FMm7XTQ713HvgQ6g/3LIOn/qnHN422OK8CZELNkHJa4QJ+4Tbp
         YJVA==
X-Forwarded-Encrypted: i=1; AL+hErFGpK9yf1xOA6gEyRAp6v3CSsw0/qy8UeKRsEm/Xbx3NpolJ+Tmx7V2LVclQr6fZzVJ7NCamnlQ8vtbxHqgIQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uEjW2KYXgrLVUyTxj27a/YFyqoGua2YAHTGmj0phUVNXIozA6iO
	57UQ7m2rBqStNZgKN4m58AAN/rG2GDPmLbw0o4dqAg76VMAP7ythf8m1
X-Gm-Gg: AZFdTZd1LXjRey5dPDK3pYwGsu/0OOagOCWCtPIdz7z0Aa4J0oRBNIBwVhJSqI69BJG
	6wp2lfjtrj5+bUEb6X7J5tBhKrNoWJoLtbMcz5AQq72xiEnuKi3CYcf5qpgzBSv/cb7qN7KuvSx
	eP2K6uk8OBTFVWLfjlgHU4QMCDCxiuurgXMWd7EX+qAbGRtqS6HcUaMUtCnsnwwgEDfPcc2jRU1
	mFwa+gYV3y/0sETnmee97yumrfjBBTF4MEOkSzvDk5aybM2++sycvfh+cXGP/k0OuWd0Sge/eHq
	jPZiCGsEIx4bsyPYeC3y6gf8joznZJafY+OVFFX7kTIWqXw0pIkjdamx3WYkDa1cq6RSOiq0hB1
	nrZ+TJciLd0gHlUbQVC2qCz6dQYofjkCN1NfAwzzIWYuVZqwQnybDF1WNYgdk1Ea81X6rWTRg87
	RYQuMmCq03JoJp0/5Hi6eqbI4K+RFXRYKm/1uEiIQ29Wblb3nmPM0vIrD12Q4a/V1Jm3ZOtiymH
	AWYoWn6cXTuu+uvvO0VwSsEIYYhwcgmyM1/prDdijIjpTZh7xqlS+y0xFRBgTdHvLn7JhkItsYQ
	KXGyiLjZhcDUNN+x21avXUL7azzAFfK00Yt+Z0FGVBgF76lrLbXCL1iA60AWUP/DG/hElbeanvW
	eafPuHLOlkhxD4QqCxTzQW06X
X-Received: by 2002:a05:6000:144d:b0:48e:412:3813 with SMTP id ffacd0b85a97d-4f005e121c0mr4583828f8f.20.1797956343764;
        Tue, 22 Dec 2026 08:19:03 -0800 (PST)
Received: from Ansuel-XPS24.localdomain ([109.52.225.136])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4eedde09e1asm20807395f8f.5.2026.12.22.08.18.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:19:03 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Tue, 22 Dec 2026 17:18:06 +0100
Subject: [PATCH net-next v27 10/15] net: Document PCS subsystem
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-phylink-generic-pcs-v27-10-b8ad23a7bcc1@gmail.com>
References: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
In-Reply-To: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
To: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Christian Marangi <ansuelsmth@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=15658; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=bF5++FsfuscqO6am8mdihVtkBut9hfYk96EtKBOCbhA=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrKqLBJkcLptI/Z0h2Nd8K12N8Ifdm5LiYjVbK4
 haPPssIp0KJATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCayqiwQAKCRCsAB0Jrb/q
 1zTxB/4kdo307qpk0rt+up12Z6NtbZ1urvBJNE7Zo18sZYu2e1HdI/KAagLrN7uLez5+X7e0Day
 NXLxdX4O9NpteP8LukybRCzHhXUG5Qhv051RefC5+AmV1H9WHhkzxvThDfOLnjJ6mJO3oKtLQYl
 D2n/sYBnmXJR9YHr83wazyUVrl0Zx7oAsH5iCA3S8c3GDnXn/6KuQgSvS3gVNvuALR8ZXJ1UPNY
 T4ntTsQQvzwY+X4D0zDBDk8MZzODFWKPq2/NgN5PaMDvdZz//9gG0V2bTIPDtbQ6/3iewYzKcA/
 /Dj14ct2idrTIe+bxv9n9qvQd1WklBtZYafV+mJhcUbVdFvC
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_081905_888783_58801E94 
X-CRM114-Status: GOOD (  32.25  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add extensive documentation of the new PCS subsystem and the fwnode
implementation with producer/consumer API.

Also update the sfp-phylink migration guide.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 Documentation/networking/index.rst       |   1 +
 Documentation/networking/pcs.rst         | 265 +++++++++++++++++++++++++++++++
 Documentation/networking/sfp-phylink.rst |  44 ++---
 3 files changed, 283 insertions(+), 27 deletions(-)

diff --git a/Documentation/networking/index.rst b/Documentation/networking/index.rst
index 44a422ad3b05..3fce8f6ac089 100644
--- a/Documentation/networking/index.rst
+++ b/Documentation/networking/index.rst
@@ -28,6 +28,7 @@ Contents:
    net_failover
    page_pool
    phy
+   pcs
    sfp-phylink
    alias
    bridge
diff --git a/Documentation/networking/pcs.rst b/Documentation/networking/pcs.rst
new file mode 100644
index 000000000000..0bb769d55d32
--- /dev/null
+++ b/Documentation/networking/pcs.rst
@@ -0,0 +1,265 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+=============
+PCS Subsystem
+=============
+
+The PCS (Physical Coding Sublayer) subsystem handles the registration and lookup
+of PCS devices. These devices contain the upper sublayers of the Ethernet
+physical layer, generally handling framing, scrambling, and encoding tasks. PCS
+devices may also include PMA (Physical Medium Attachment) components. PCS
+devices transfer data between the Link-layer MAC device, and the rest of the
+physical layer, typically via a serdes. The output of the serdes may be
+connected more-or-less directly to the medium when using fiber-optic or
+backplane connections (1000BASE-SX, 1000BASE-KX, etc). It may also communicate
+with a separate PHY (such as over SGMII) which handles the connection to the
+medium (such as 1000BASE-T).
+
+Remark on usage of .mac_select_pcs and fw_node PCS
+--------------------------------------------------
+
+There are generally two ways to look up a PCS device.
+
+1. MAC OP struct .mac_select_pcs (considered deprecated)
+2. Internal PCS handling with ``num_possible_pcs`` and ``fill_available_pcs``
+
+Implementation 1 leaves the entire handling of the PCS to the MAC
+driver with the selection of the PCS driven by .mac_select_pcs.
+Custom implementations are required if the PCS is external to the MAC
+and needs to be handled by a separate driver.
+
+Implementation 2 makes the phylink core code to select the PCS
+provided by ``num_possible_pcs`` and ``fill_available_pcs`` either
+via internal MAC handling or firmware node (fwnode)
+
+Implementation 1 is considered deprecated and it's suggested to
+switch to implementation 2 and where possible switch to firmware
+node design.
+
+.. _pcs_fwnode:
+
+Looking up PCS Devices (fwnode implementation)
+-----------------------------------------------
+
+The lookup of a PCS device follows the common producer/consumer implementation
+used by similar subsystems with a ``#pcs-cells`` on the producer and a
+``pcs-handle`` property on the consumer::
+
+    pcs: pcs {
+        // ...
+        #pcs-cells = <0>;
+    };
+
+    ethernet-controller {
+        // ...
+        pcs-handle = <&pcs>;
+    };
+
+On :c:func:`phylink_create`, phylink will use the ``num_possible_pcs``
+value and ``fill_available_pcs`` helper function in
+:c:struct:`phylink_config` to compose the list of available PCS that can be
+used for the phylink instance.
+
+Phylink will then internally handle the selection of the correct PCS for
+the requested interface mode based on the interface modes configured in
+``pcs_interfaces`` in :c:struct:`phylink_config` struct and
+``supported_interfaces`` in :c:struct:`phylink_pcs` struct.
+
+A PCS is considered eligible when the requested interface mode is present
+in both ``pcs_interfaces`` in :c:struct:`phylink_config` struct and
+``supported_interfaces`` in :c:struct:`phylink_pcs` struct.
+
+In :c:struct:`phylink_config`, ``supported_interfaces`` lists the interface
+modes supported by the MAC, and ``pcs_interfaces`` identifies the modes that
+require a dedicated PCS.
+
+For the special implementation where the PCS is internal or part of the MAC
+and a dedicated driver is not needed, it's possible to leave the implementation
+of the PCS to the MAC driver and just implement the ``num_possible_pcs``
+value and ``fill_available_pcs`` helper  function in
+:c:struct:`phylink_config` referencing the local :c:struct:`phylink_pcs`
+struct allocated from the MAC driver.
+
+.. _pcs_consumer:
+
+Using PCS Devices
+-----------------
+
+To use a PCS, either implement the ``mac_select_pcs`` callback of
+:c:struct:`phylink_mac_ops` or configure phylink's PCS selection through
+:c:struct:`phylink_config`. For phylink's PCS selection, set a positive
+``num_possible_pcs``, a ``fill_available_pcs`` callback and a non-empty
+``pcs_interfaces`` bitmap together. If the port can operate without a dedicated
+PCS and none is described, leave all three fields empty and list only the
+interface modes that can operate without a dedicated PCS in
+``supported_interfaces``.
+
+The fwnode implementation exposes simple helpers to parse the PCS from
+the fwnode :c:func:`fwnode_phylink_pcs_count` and
+:c:func:`fwnode_phylink_pcs_parse`. The :c:func:`fwnode_phylink_pcs_count` helper
+takes the fwnode where the ``pcs-handle`` should be parsed and return the
+number of PCS entries described in the fwnode.
+The :c:func:`fwnode_phylink_pcs_parse` helper takes three arguments,
+the fwnode where the ``pcs-handle`` should be parsed, an allocated array
+of :c:struct:`phylink_pcs` pointer where to put the parsed PCS from the fwnode
+and the maximum number of PCS to parse.
+The parser fills the array with the available PCS and returns the number of
+entries stored. It skips individual references for which :c:func:`fwnode_pcs_get`
+returns ``-ENODEV``. If the fwnode lacks a ``pcs-handle`` property, the parser
+itself returns ``-ENODEV``.
+
+A phylink instance may use multiple PCS devices. The maximum number is reported
+through ``num_possible_pcs``.
+
+It's mandatory to specify for what interface a PCS is needed. This can be done
+by filling the ``pcs_interfaces`` in :c:struct:`phylink_config` struct.
+If the requested interface mode is not present in this bitmask, phylink does
+not search for a PCS for  that specific mode. (example MAC doesn't need a PCS
+for SGMII but require one for USXGMII)
+
+Starting with a zero-initialized configuration, the following example adds
+USXGMII only when :c:func:`fwnode_phylink_pcs_count` finds a PCS reference.
+The count is zero when ``pcs-handle`` is absent or ``CONFIG_FWNODE_PCS`` is
+disabled. A reference still counts when its provider has yet to probe::
+
+   static int mac_fill_available_pcs(struct phylink_config *config,
+                                     struct phylink_pcs **available_pcs,
+                                     unsigned int num_possible_pcs)
+   {
+        struct device *dev = config->dev;
+
+        return fwnode_phylink_pcs_parse(dev_fwnode(dev), available_pcs,
+                                        num_possible_pcs);
+   }
+
+   static int mac_setup_phylink(struct net_device *netdev)
+   {
+      struct phylink_config *config;
+      int num_possible_pcs;
+
+      // ...
+
+      config->dev = &netdev->dev;
+
+      // ...
+
+      __set_bit(PHY_INTERFACE_MODE_INTERNAL, config->supported_interfaces);
+      __set_bit(PHY_INTERFACE_MODE_SGMII, config->supported_interfaces);
+      __set_bit(PHY_INTERFACE_MODE_1000BASEX, config->supported_interfaces);
+
+      num_possible_pcs = fwnode_phylink_pcs_count(dev_fwnode(netdev->dev.parent));
+      if (num_possible_pcs) {
+          config->num_possible_pcs = num_possible_pcs;
+          config->fill_available_pcs = mac_fill_available_pcs;
+          __set_bit(PHY_INTERFACE_MODE_USXGMII, config->supported_interfaces);
+          __set_bit(PHY_INTERFACE_MODE_USXGMII, config->pcs_interfaces);
+      }
+
+      phylink = phylink_create(config, //...
+
+Phylink allocates a temporary array of ``num_possible_pcs`` pointers to
+:c:struct:`phylink_pcs` and passes it to ``fill_available_pcs``. The
+callback fills the array with pointers to existing PCS instances. It must
+stay within the capacity passed as the third argument and use the array
+only for the duration of the call. Phylink frees the array after processing
+the entries.
+
+Phylink calls ``fill_available_pcs`` during :c:func:`phylink_create` and can
+call it again to refresh the list on provider notifications.
+
+Phylink manages PCS attachment, selection and detachment. Each PCS can
+attach to only one phylink instance at a time. The MAC driver or PCS
+provider owns the PCS and must keep it and the resources used by its
+callbacks valid until teardown completes. For a PCS supplied directly by
+the MAC driver, this means keeping it valid until :c:func:`phylink_destroy`
+returns. For a provider's PCS, keep it valid until
+:c:func:`fwnode_pcs_del_provider` returns or managed provider removal
+completes.
+
+.. _pcs_producer:
+
+Writing PCS Drivers
+-------------------
+
+To write a PCS driver, first implement :c:struct:`phylink_pcs_ops`. Then,
+register your PCS in your probe function using :c:func:`fwnode_pcs_add_provider`.
+The :c:func:`fwnode_pcs_add_provider` takes three arguments, the fwnode where
+the PCS provider should be registered to, a xlate function to return the requested
+PCS based on ``#pcs-cells`` and a pointer to reference private data for the xlate
+function.
+
+The PCS will then be registered to a global list of PCS provider that the
+PCS fwnode implementation will use to parse it.
+
+For the simple case where the PCS driver expose a single PCS,
+:c:func:`fwnode_pcs_simple_xlate` can be used as the xlate function.
+
+You must call :c:func:`fwnode_pcs_del_provider` from your remove function
+on driver detach.
+
+A devm variant, :c:func:`devm_fwnode_pcs_add_provider`, is available to
+automatically release the PCS provider on driver detach.
+Arrange for devres to unregister the provider before releasing the PCS and
+the resources used by its callbacks.
+
+It's worth to mention that xlate function MUST reference already allocated
+:c:struct:`phylink_pcs` pointer and MUST NOT dynamically allocate new PCS.
+The returned pointer is used to identify the PCS across provider lookup and
+removal notifications.
+
+Late PCS registration handling
+------------------------------
+
+It's possible that a PCS becomes available after the MAC finishes probing.
+If the provider has yet to register, :c:func:`fwnode_pcs_get` returns
+``-ENODEV`` for the reference. :c:func:`fwnode_phylink_pcs_parse` skips that
+reference, so MAC probing can continue.
+
+This is to prevent race condition with particular devices that register
+MAC and PCS with USB or PCIe and require the MAC to be registered before
+the PCS.
+
+The phylink logic correctly handle this special case and keep the phylink
+instance in a fail condition.
+
+Each phylink instance with a non-empty ``pcs_interfaces`` bitmap registers
+for PCS provider notifications. When processing a provider addition or
+removal, the ``pcs_provider_notify()`` callback reparses the available PCS
+through ``fill_available_pcs`` and refreshes the instance's PCS list.
+
+Removing the active PCS forces a major reconfiguration if the link is
+enabled. If a previous major configuration failed, a change to the PCS list
+forces a retry while phylink is running.
+
+In an SFP scenario, with no currently usable interface, phylink defers module
+insertion with ``-EAGAIN`` if the module supports an interface listed in
+``pcs_interfaces`` and the SFP socket waits with its transmitter disabled.
+After phylink adds a PCS to its list and refreshes its interface mask, it
+calls ``sfp_upstream_retry_module()`` and if there is usable interface,
+the SFP the module insertion is retried.
+
+Advertisement handling
+----------------------
+
+For links without a PHY, phylink preserves user advertisement restrictions
+when it rebuilds capabilities after a PCS provider change. This includes link
+modes restricted through ``ethtool -s`` and pause modes restricted through
+``ethtool -A``. Removing an SFP module clears the restrictions for that
+module.
+
+With an attached PHY, phylib owns the active advertisement. Phylink limits
+the initial PHY advertisement to the validated link modes. A PCS provider
+refresh subsequently revalidates phylib's current advertisement for
+phylink's own state. The ethtool settings path filters the request against
+the currently supported modes before passing it to phylib. Modes filtered
+out of a request while the PCS is unavailable must be requested again once
+those modes are available.
+
+API Reference
+-------------
+
+.. kernel-doc:: include/linux/pcs/pcs.h
+   :internal:
+
+.. kernel-doc:: include/linux/pcs/pcs-provider.h
+   :internal:
diff --git a/Documentation/networking/sfp-phylink.rst b/Documentation/networking/sfp-phylink.rst
index 5bf285d73e8a..90d8fa1a6972 100644
--- a/Documentation/networking/sfp-phylink.rst
+++ b/Documentation/networking/sfp-phylink.rst
@@ -311,33 +311,23 @@ this documentation.
 
         priv->pcs = lynx_pcs_create_mdiodev(bus, 0);
 
-    Some PCS can be recovered based on firmware information:
-
-    .. code-block:: c
-
-        priv->pcs = lynx_pcs_create_fwnode(of_fwnode_handle(node));
-
-12. Populate the :c:func:`mac_select_pcs` callback and add it to your
-    :c:type:`struct phylink_mac_ops <phylink_mac_ops>` set of ops. This function
-    must return a pointer to the relevant :c:type:`struct phylink_pcs <phylink_pcs>`
-    that will be used for the requested link configuration:
-
-    .. code-block:: c
-
-        static struct phylink_pcs *foo_select_pcs(struct phylink_config *config,
-                                                  phy_interface_t interface)
-        {
-                struct foo_priv *priv = container_of(config, struct foo_priv,
-                                                     phylink_config);
-
-                if ( /* 'interface' needs a PCS to function */ )
-                        return priv->pcs;
-
-                return NULL;
-        }
-
-    See :c:func:`mvpp2_select_pcs` for an example of a driver that has multiple
-    internal PCS.
+    PCS that should be recovered based on firmware information should implement
+    the external PCS as a :ref:`PCS provider <pcs_producer>` and reference it
+    with the use of PCS fwnode helper :ref:`PCS fwnode helper <pcs_fwnode>`.
+
+12. To let phylink select the PCS, set a positive ``num_possible_pcs``, a
+    ``fill_available_pcs`` callback and a non-empty ``pcs_interfaces`` bitmap
+    together in your :c:type:`struct phylink_config <phylink_config>`. Set
+    ``pcs_interfaces`` to the interface modes that require a dedicated PCS.
+    If the port has no possible dedicated PCS, leave all three fields
+    empty.
+
+    Refer to :ref:`Documentation/networking/pcs.rst <pcs_consumer>` for
+    further details and examples.
+
+    Notice that the previous implementation of populating
+    :c:func:`mac_select_pcs` is considered deprecated in favor of the new
+    described above.
 
 13. Fill-in all the :c:type:`phy_interface_t <phy_interface_t>` (i.e. all MAC to
     PHY link modes) that your MAC can output. The following example shows a

-- 
2.55.0


